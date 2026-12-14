import std/[algorithm, atomics, monotimes, net, os, strutils, times]

type
  JobSpec = object
    id: string
    timeoutMs: int

  JobC = object
    id: cstring
    timeoutMs: int

  ResultC = object
    kind: int
    detail: int64

  WorkerArg = object
    host: cstring
    port: int
    hostHeader: cstring
    basePath: cstring
    jobs: ptr UncheckedArray[JobC]
    numJobs: int
    results: ptr UncheckedArray[ResultC]
    nextIdx: ptr Atomic[int]

proc percentEncode(input: string): string =
  result = newStringOfCap(input.len)
  for ch in input:
    if ch in {'A'..'Z', 'a'..'z', '0'..'9', '-', '_', '.', '~'}:
      result.add(ch)
    else:
      result.add('%')
      result.add(toHex(ord(ch), 2))

proc findHeaderEnd(buf: string): tuple[hdrEnd: int, bodyStart: int] =
  let crlfPos = buf.find("\r\n\r\n")
  if crlfPos >= 0:
    return (crlfPos, crlfPos + 4)
  let lfPos = buf.find("\n\n")
  if lfPos >= 0:
    return (lfPos, lfPos + 2)
  (-1, -1)

proc decodeChunked(body: string): tuple[ok: bool, data: string] =
  var outStr = newStringOfCap(body.len)
  var pos = 0
  while pos < body.len:
    let lineEnd = body.find("\r\n", pos)
    if lineEnd < 0:
      return (false, "")
    let sizeLine = body[pos ..< lineEnd]
    let semi = sizeLine.find(';')
    let hexPart = (if semi >= 0: sizeLine[0 ..< semi] else: sizeLine).strip()
    var chunkLen = 0
    try:
      chunkLen = parseHexInt(hexPart)
    except ValueError:
      return (false, "")
    pos = lineEnd + 2
    if chunkLen == 0:
      return (true, outStr)
    if pos + chunkLen > body.len:
      return (false, "")
    outStr.add(body[pos ..< pos + chunkLen])
    pos += chunkLen
    if pos + 2 <= body.len and body[pos ..< pos + 2] == "\r\n":
      pos += 2
  (true, outStr)

proc remainingMs(deadline: MonoTime): int {.inline.} =
  let diff = deadline - getMonoTime()
  int(inMilliseconds(diff))

proc executeJob(host: string, port: int, hostHeader: string, basePath: string, jobId: string, timeoutMs: int): ResultC =
  let deadline = getMonoTime() + initDuration(milliseconds = timeoutMs)
  var rem = remainingMs(deadline)
  if rem <= 0:
    return ResultC(kind: 2, detail: 0)

  var sock = newSocket()
  var response = newStringOfCap(512)
  try:
    sock.connect(host, Port(port), timeout = rem)
    rem = remainingMs(deadline)
    if rem <= 0:
      return ResultC(kind: 2, detail: 0)

    let req = "GET " & basePath & "/job/" & percentEncode(jobId) &
      " HTTP/1.1\r\nHost: " & hostHeader & "\r\nConnection: close\r\n\r\n"
    sock.send(req)

    var buf = newString(4096)
    while true:
      rem = remainingMs(deadline)
      if rem <= 0:
        return ResultC(kind: 2, detail: 0)
      let n = sock.recv(addr buf[0], buf.len, timeout = rem)
      if n <= 0:
        break
      response.add(buf[0 ..< n])
  except CatchableError:
    return ResultC(kind: 2, detail: 0)
  finally:
    try:
      sock.close()
    except CatchableError:
      discard

  let (hdrEnd, bodyStart) = findHeaderEnd(response)
  if hdrEnd < 0:
    return ResultC(kind: 2, detail: 0)

  let headersStr = response[0 ..< hdrEnd]
  let headerLines = headersStr.splitLines()
  if headerLines.len == 0:
    return ResultC(kind: 2, detail: 0)

  let statusParts = headerLines[0].splitWhitespace()
  if statusParts.len < 2:
    return ResultC(kind: 2, detail: 0)

  var statusCode = 0
  try:
    statusCode = parseInt(statusParts[1])
  except ValueError:
    return ResultC(kind: 2, detail: 0)

  if statusCode != 200:
    return ResultC(kind: 1, detail: int64(statusCode))

  var isChunked = false
  for i in 1 ..< headerLines.len:
    let colonPos = headerLines[i].find(':')
    if colonPos > 0:
      let k = headerLines[i][0 ..< colonPos].strip().toLowerAscii()
      let v = headerLines[i][colonPos + 1 .. ^1].toLowerAscii()
      if k == "transfer-encoding" and "chunked" in v:
        isChunked = true
        break

  var body = response[bodyStart .. ^1]
  if isChunked:
    let (ok, decoded) = decodeChunked(body)
    if not ok:
      return ResultC(kind: 2, detail: 0)
    body = decoded

  try:
    let val = parseBiggestInt(body.strip())
    return ResultC(kind: 0, detail: int64(val))
  except ValueError:
    return ResultC(kind: 2, detail: 0)

proc workerProc(arg: WorkerArg) {.thread.} =
  let host = $arg.host
  let hostHeader = $arg.hostHeader
  let basePath = $arg.basePath
  while true:
    let idx = arg.nextIdx[].fetchAdd(1, moRelaxed)
    if idx >= arg.numJobs:
      break
    let jobId = $arg.jobs[idx].id
    let timeoutMs = arg.jobs[idx].timeoutMs
    arg.results[idx] = executeJob(host, arg.port, hostHeader, basePath, jobId, timeoutMs)

proc parseBaseUrl(baseUrl: string): tuple[host: string, port: int, hostHeader: string, basePath: string] =
  var rest = baseUrl.strip()
  var defaultPort = 80
  if rest.startsWith("http://"):
    rest = rest[7 .. ^1]
  elif rest.startsWith("https://"):
    rest = rest[8 .. ^1]
    defaultPort = 443

  let slashPos = rest.find('/')
  var authority = rest
  var basePath = ""
  if slashPos >= 0:
    authority = rest[0 ..< slashPos]
    basePath = rest[slashPos .. ^1].strip(leading = false, trailing = true, chars = {'/'})

  let colonPos = authority.rfind(':')
  var host = authority
  var port = defaultPort
  if colonPos >= 0:
    host = authority[0 ..< colonPos]
    port = parseInt(authority[colonPos + 1 .. ^1])

  (host, port, authority, basePath)

proc main() =
  if paramCount() < 3:
    stderr.writeLine("Usage: main <base_url> <jobs_file> <concurrency>")
    quit(1)

  let (host, port, hostHeader, basePath) = parseBaseUrl(paramStr(1))
  let jobsPath = paramStr(2)
  let concurrency = max(1, parseInt(paramStr(3)))

  var jobs: seq[JobSpec] = @[]
  for raw in readFile(jobsPath).splitLines():
    let line = raw.strip()
    if line.len == 0 or line.startsWith("#"):
      continue
    let parts = line.splitWhitespace()
    if parts.len >= 2:
      try:
        jobs.add(JobSpec(id: parts[0], timeoutMs: parseInt(parts[1])))
      except ValueError:
        discard

  var results = newSeq[ResultC](jobs.len)
  if jobs.len > 0:
    var jobBuf = cast[ptr UncheckedArray[JobC]](allocShared0(jobs.len * sizeof(JobC)))
    var cStrings = newSeq[cstring](jobs.len)
    for i in 0 ..< jobs.len:
      let s = jobs[i].id
      let mem = cast[ptr UncheckedArray[char]](allocShared(s.len + 1))
      for j in 0 ..< s.len:
        mem[j] = s[j]
      mem[s.len] = '\0'
      cStrings[i] = cast[cstring](mem)
      jobBuf[i] = JobC(id: cStrings[i], timeoutMs: jobs[i].timeoutMs)

    var resBuf = cast[ptr UncheckedArray[ResultC]](allocShared0(jobs.len * sizeof(ResultC)))
    var nextIdx: Atomic[int]
    nextIdx.store(0)

    let workerCount = min(concurrency, jobs.len)
    let arg = WorkerArg(
      host: host.cstring,
      port: port,
      hostHeader: hostHeader.cstring,
      basePath: basePath.cstring,
      jobs: jobBuf,
      numJobs: jobs.len,
      results: resBuf,
      nextIdx: addr nextIdx
    )

    var threads = newSeq[Thread[WorkerArg]](workerCount)
    for i in 0 ..< workerCount:
      createThread(threads[i], workerProc, arg)
    for i in 0 ..< workerCount:
      joinThread(threads[i])

    for i in 0 ..< jobs.len:
      results[i] = resBuf[i]
      deallocShared(cast[pointer](cStrings[i]))
    deallocShared(cast[pointer](jobBuf))
    deallocShared(cast[pointer](resBuf))

  var indices = newSeq[int](jobs.len)
  for i in 0 ..< jobs.len:
    indices[i] = i
  indices.sort do (a, b: int) -> int:
    cmp(jobs[a].id, jobs[b].id)

  var completed: int64 = 0
  var failed: int64 = 0
  var checksum: int64 = 0
  var outBuf = newStringOfCap(1024)

  for idx in indices:
    let id = jobs[idx].id
    let res = results[idx]
    if res.kind == 0:
      inc completed
      checksum += res.detail
      outBuf.add(id & " ok " & $res.detail & "\n")
    elif res.kind == 1:
      inc failed
      outBuf.add(id & " http_error " & $res.detail & "\n")
    else:
      inc failed
      outBuf.add(id & " timeout\n")

  outBuf.add("completed " & $completed & " failed " & $failed & " checksum " & $checksum & "\n")
  stdout.write(outBuf)

main()
