import Darwin
import Foundation

struct JobInput {
    let id: String
    let timeoutMs: Int
}

enum JobOutcome {
    case ok(Int64)
    case httpError(Int)
    case timeout
}

struct JobResult {
    let id: String
    let outcome: JobOutcome
}

struct ResolvedEndpoint {
    let host: String
    let port: UInt16
    let basePath: String
    let family: Int32
    let socktype: Int32
    let proto: Int32
    let addr: sockaddr_storage
    let addrLen: socklen_t
}

func resolveEndpoint(baseUrl: String) -> ResolvedEndpoint? {
    guard let url = URL(string: baseUrl), let host = url.host else { return nil }
    let port = UInt16(url.port ?? 80)
    var basePath = url.path
    if basePath == "/" { basePath = "" }
    while basePath.hasSuffix("/") {
        basePath.removeLast()
    }

    var hints = addrinfo()
    hints.ai_family = AF_UNSPEC
    hints.ai_socktype = SOCK_STREAM
    var res: UnsafeMutablePointer<addrinfo>?
    let portStr = String(port)
    let status = getaddrinfo(host, portStr, &hints, &res)
    guard status == 0, let first = res else { return nil }
    defer { freeaddrinfo(res) }

    var storage = sockaddr_storage()
    let len = first.pointee.ai_addrlen
    withUnsafeMutableBytes(of: &storage) { dst in
        let src = UnsafeRawBufferPointer(start: first.pointee.ai_addr, count: Int(len))
        dst.copyMemory(from: src)
    }

    return ResolvedEndpoint(
        host: host,
        port: port,
        basePath: basePath,
        family: first.pointee.ai_family,
        socktype: first.pointee.ai_socktype,
        proto: first.pointee.ai_protocol,
        addr: storage,
        addrLen: len
    )
}

func nowNs() -> UInt64 {
    return DispatchTime.now().uptimeNanoseconds
}

func remainingMs(until deadlineNs: UInt64) -> Int32 {
    let now = nowNs()
    if now >= deadlineNs { return 0 }
    let diffMs = (deadlineNs - now) / 1_000_000
    return diffMs > UInt64(Int32.max) ? Int32.max : Int32(max(1, diffMs))
}

func waitSocket(_ fd: Int32, events: Int16, deadlineNs: UInt64) -> Bool {
    while true {
        let rem = remainingMs(until: deadlineNs)
        if rem <= 0 { return false }
        var pfd = pollfd(fd: fd, events: events, revents: 0)
        let rc = poll(&pfd, 1, rem)
        if rc > 0 { return true }
        if rc == 0 { return false }
        if errno == EINTR { continue }
        return false
    }
}

func decodeChunkedBody(_ raw: [UInt8]) -> [UInt8] {
    var out: [UInt8] = []
    var i = 0
    while i < raw.count {
        var lineEnd = i
        while lineEnd + 1 < raw.count && !(raw[lineEnd] == 13 && raw[lineEnd + 1] == 10) {
            lineEnd += 1
        }
        guard lineEnd + 1 < raw.count else { break }
        let sizeStr = String(decoding: raw[i..<lineEnd], as: UTF8.self)
            .split(separator: ";")[0]
            .trimmingCharacters(in: .whitespaces)
        guard let chunkSize = Int(sizeStr, radix: 16) else { break }
        i = lineEnd + 2
        if chunkSize == 0 { break }
        let end = min(raw.count, i + chunkSize)
        out.append(contentsOf: raw[i..<end])
        i = end + 2
    }
    return out
}

func runJob(_ job: JobInput, endpoint: ResolvedEndpoint) -> JobResult {
    let deadlineNs = nowNs() + UInt64(max(1, job.timeoutMs)) * 1_000_000
    let fd = socket(endpoint.family, endpoint.socktype, endpoint.proto)
    if fd < 0 {
        return JobResult(id: job.id, outcome: .timeout)
    }

    var timedOut = false
    defer {
        close(fd)
        if timedOut {
            usleep(5_000)
        }
    }

    var noSigPipe: Int32 = 1
    setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &noSigPipe, socklen_t(MemoryLayout<Int32>.size))

    let flags = fcntl(fd, F_GETFL, 0)
    if flags >= 0 {
        _ = fcntl(fd, F_SETFL, flags | O_NONBLOCK)
    }

    var addrCopy = endpoint.addr
    let connectRc = withUnsafePointer(to: &addrCopy) { ptr in
        ptr.withMemoryRebound(to: sockaddr.self, capacity: 1) { sockPtr in
            connect(fd, sockPtr, endpoint.addrLen)
        }
    }

    if connectRc < 0 {
        if errno != EINPROGRESS {
            timedOut = true
            return JobResult(id: job.id, outcome: .timeout)
        }
        if !waitSocket(fd, events: Int16(POLLOUT), deadlineNs: deadlineNs) {
            timedOut = true
            return JobResult(id: job.id, outcome: .timeout)
        }
        var soError: Int32 = 0
        var errLen = socklen_t(MemoryLayout<Int32>.size)
        if getsockopt(fd, SOL_SOCKET, SO_ERROR, &soError, &errLen) != 0 || soError != 0 {
            timedOut = true
            return JobResult(id: job.id, outcome: .timeout)
        }
    }

    let encodedId = job.id.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? job.id
    let requestText = "GET \(endpoint.basePath)/job/\(encodedId) HTTP/1.1\r\nHost: \(endpoint.host):\(endpoint.port)\r\nConnection: close\r\n\r\n"
    let reqBytes = Array(requestText.utf8)

    var sent = 0
    while sent < reqBytes.count {
        if !waitSocket(fd, events: Int16(POLLOUT), deadlineNs: deadlineNs) {
            timedOut = true
            return JobResult(id: job.id, outcome: .timeout)
        }
        let n = reqBytes.withUnsafeBytes { buf -> Int in
            guard let base = buf.baseAddress else { return -1 }
            return send(fd, base.advanced(by: sent), reqBytes.count - sent, 0)
        }
        if n > 0 {
            sent += n
        } else if n < 0 && (errno == EAGAIN || errno == EWOULDBLOCK || errno == EINTR) {
            continue
        } else {
            timedOut = true
            return JobResult(id: job.id, outcome: .timeout)
        }
    }

    var responseBytes: [UInt8] = []
    responseBytes.reserveCapacity(512)
    var recvBuf = [UInt8](repeating: 0, count: 4096)

    while true {
        if !waitSocket(fd, events: Int16(POLLIN), deadlineNs: deadlineNs) {
            timedOut = true
            return JobResult(id: job.id, outcome: .timeout)
        }
        let n = recv(fd, &recvBuf, recvBuf.count, 0)
        if n > 0 {
            responseBytes.append(contentsOf: recvBuf[0..<n])
        } else if n == 0 {
            break
        } else if errno == EAGAIN || errno == EWOULDBLOCK || errno == EINTR {
            continue
        } else {
            timedOut = true
            return JobResult(id: job.id, outcome: .timeout)
        }
    }

    var headerEnd = -1
    if responseBytes.count >= 4 {
        for i in 0...(responseBytes.count - 4) {
            if responseBytes[i] == 13 && responseBytes[i + 1] == 10 &&
               responseBytes[i + 2] == 13 && responseBytes[i + 3] == 10 {
                headerEnd = i
                break
            }
        }
    }
    guard headerEnd >= 0 else {
        timedOut = true
        return JobResult(id: job.id, outcome: .timeout)
    }

    let headerText = String(decoding: responseBytes[0..<headerEnd], as: UTF8.self)
    let headerLines = headerText.split(separator: "\r\n")
    guard let statusLine = headerLines.first else {
        timedOut = true
        return JobResult(id: job.id, outcome: .timeout)
    }
    let statusParts = statusLine.split(separator: " ")
    guard statusParts.count >= 2, let statusCode = Int(statusParts[1]) else {
        timedOut = true
        return JobResult(id: job.id, outcome: .timeout)
    }

    if statusCode != 200 {
        return JobResult(id: job.id, outcome: .httpError(statusCode))
    }

    let isChunked = headerLines.dropFirst().contains { line in
        line.lowercased().contains("transfer-encoding:") && line.lowercased().contains("chunked")
    }
    let rawBody = Array(responseBytes[(headerEnd + 4)...])
    let bodyBytes = isChunked ? decodeChunkedBody(rawBody) : rawBody
    let bodyText = String(decoding: bodyBytes, as: UTF8.self).trimmingCharacters(in: .whitespacesAndNewlines)
    guard let value = Int64(bodyText) else {
        timedOut = true
        return JobResult(id: job.id, outcome: .timeout)
    }
    return JobResult(id: job.id, outcome: .ok(value))
}

let args = CommandLine.arguments
guard args.count >= 4 else {
    fputs("Usage: main <base_url> <jobs_file> <concurrency>\n", stderr)
    exit(1)
}

let baseUrl = args[1]
let jobsPath = args[2]
let concurrency = max(1, Int(args[3]) ?? 4)

guard let endpoint = resolveEndpoint(baseUrl: baseUrl) else {
    fputs("Invalid base_url: \(baseUrl)\n", stderr)
    exit(1)
}

let jobsText: String
do {
    jobsText = try String(contentsOfFile: jobsPath, encoding: .utf8)
} catch {
    fputs("Failed to read \(jobsPath): \(error)\n", stderr)
    exit(1)
}

var jobs: [JobInput] = []
for rawLine in jobsText.split(whereSeparator: { $0 == "\n" || $0 == "\r" }) {
    let line = rawLine.trimmingCharacters(in: .whitespacesAndNewlines)
    if line.isEmpty || line.hasPrefix("#") { continue }
    let parts = line.split(whereSeparator: { $0 == " " || $0 == "\t" })
    if parts.count >= 2, let timeout = Int(parts[1]) {
        jobs.append(JobInput(id: String(parts[0]), timeoutMs: timeout))
    }
}

let workerCount = min(concurrency, max(1, jobs.count))
var results = [JobResult?](repeating: nil, count: jobs.count)
var nextIndex = 0
let lock = NSLock()
let group = DispatchGroup()
let queue = DispatchQueue.global(qos: .userInitiated)

for _ in 0..<workerCount {
    group.enter()
    queue.async {
        defer { group.leave() }
        while true {
            lock.lock()
            let idx = nextIndex
            if idx >= jobs.count {
                lock.unlock()
                return
            }
            nextIndex += 1
            lock.unlock()

            let res = runJob(jobs[idx], endpoint: endpoint)
            lock.lock()
            results[idx] = res
            lock.unlock()
        }
    }
}

group.wait()

let finalResults = results.compactMap { $0 }.sorted { a, b in
    a.id.utf8.lexicographicallyPrecedes(b.id.utf8)
}

var okCount = 0
var failCount = 0
var checksum: Int64 = 0
var outputLines: [String] = []
outputLines.reserveCapacity(finalResults.count + 1)

for res in finalResults {
    switch res.outcome {
    case .ok(let value):
        okCount += 1
        checksum += value
        outputLines.append("\(res.id) ok \(value)")
    case .httpError(let status):
        failCount += 1
        outputLines.append("\(res.id) http_error \(status)")
    case .timeout:
        failCount += 1
        outputLines.append("\(res.id) timeout")
    }
}

outputLines.append("completed \(okCount) failed \(failCount) checksum \(checksum)")
print(outputLines.joined(separator: "\n"))
