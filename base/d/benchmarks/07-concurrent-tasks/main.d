import core.stdc.errno : EINTR, errno;
import core.stdc.stdlib : exit;
import core.sync.mutex : Mutex;
import core.thread : Thread;
import core.time : dur, Duration, MonoTime;
import std.algorithm : min, sort;
import std.ascii : toLower;
import std.conv : to;
import std.file : readText;
import std.socket : Address, getAddress, ProtocolType, Socket, SocketOption, SocketOptionLevel, SocketType;
import std.stdio : stderr, writefln;
import std.string : indexOf, splitLines, startsWith, strip;

version (Posix) {
    import core.sys.posix.signal : SIG_IGN, signal, SIGPIPE;
}

struct Job {
    string id;
    long timeoutMs;
}

enum OutcomeKind {
    ok,
    httpError,
    timeout
}

struct JobResult {
    string id;
    OutcomeKind kind;
    long detail;
}

final class SharedState {
    Address addr;
    string hostHeader;
    Job[] jobs;
    JobResult[] results;
    Mutex lock;
    size_t nextIndex;

    this(Address addr, string hostHeader, Job[] jobs, JobResult[] results) {
        this.addr = addr;
        this.hostHeader = hostHeader;
        this.jobs = jobs;
        this.results = results;
        this.lock = new Mutex();
        this.nextIndex = 0;
    }
}

string percentEncode(string src) {
    static immutable char[16] hex = "0123456789ABCDEF";
    char[] outBuf;
    outBuf.reserve(src.length * 3);
    foreach (ubyte b; cast(const(ubyte)[]) src) {
        bool safe = (b >= 'A' && b <= 'Z') || (b >= 'a' && b <= 'z') ||
                    (b >= '0' && b <= '9') || b == '-' || b == '_' || b == '.' || b == '~';
        if (safe) {
            outBuf ~= cast(char) b;
        } else {
            outBuf ~= '%';
            outBuf ~= hex[b >> 4];
            outBuf ~= hex[b & 0x0F];
        }
    }
    return cast(string) outBuf;
}

bool headerContainsChunked(const(ubyte)[] headers) {
    string hdrStr = cast(string) headers;
    size_t i = 0;
    while (i < hdrStr.length) {
        size_t lineStart = i;
        while (i < hdrStr.length && hdrStr[i] != '\n') {
            i++;
        }
        size_t lineEnd = i;
        if (i < hdrStr.length && hdrStr[i] == '\n') {
            i++;
        }
        if (lineEnd > lineStart && hdrStr[lineEnd - 1] == '\r') {
            lineEnd--;
        }
        string line = hdrStr[lineStart .. lineEnd];
        ptrdiff_t colon = line.indexOf(':');
        if (colon < 0) {
            continue;
        }
        string key = strip(line[0 .. colon]);
        if (key.length == "transfer-encoding".length) {
            bool match = true;
            foreach (k, c; key) {
                if (toLower(c) != "transfer-encoding"[k]) {
                    match = false;
                    break;
                }
            }
            if (match) {
                string val = strip(line[colon + 1 .. $]);
                char[] lowerVal = new char[val.length];
                foreach (k, c; val) {
                    lowerVal[k] = cast(char) toLower(c);
                }
                if ((cast(string) lowerVal).indexOf("chunked") >= 0) {
                    return true;
                }
            }
        }
    }
    return false;
}

bool decodeChunked(const(ubyte)[] raw, out const(ubyte)[] decoded) {
    ubyte[] outBuf;
    outBuf.reserve(raw.length);
    size_t pos = 0;

    while (pos < raw.length) {
        size_t crlf = pos;
        bool found = false;
        while (crlf + 1 < raw.length) {
            if (raw[crlf] == '\r' && raw[crlf + 1] == '\n') {
                found = true;
                break;
            }
            crlf++;
        }
        if (!found) {
            return false;
        }

        string sizeLine = cast(string) raw[pos .. crlf];
        ptrdiff_t semi = sizeLine.indexOf(';');
        if (semi >= 0) {
            sizeLine = sizeLine[0 .. semi];
        }
        sizeLine = strip(sizeLine);
        if (sizeLine.length == 0) {
            return false;
        }
        size_t chunkSize = 0;
        try {
            chunkSize = to!size_t(sizeLine, 16);
        } catch (Exception) {
            return false;
        }

        pos = crlf + 2;
        if (chunkSize == 0) {
            decoded = outBuf;
            return true;
        }
        if (pos + chunkSize > raw.length) {
            return false;
        }
        outBuf ~= raw[pos .. pos + chunkSize];
        pos += chunkSize;
        if (pos + 2 <= raw.length && raw[pos] == '\r' && raw[pos + 1] == '\n') {
            pos += 2;
        }
    }

    decoded = outBuf;
    return true;
}

JobResult executeJob(Address addr, string hostHeader, const Job job) {
    JobResult result = JobResult(job.id, OutcomeKind.timeout, 0);
    MonoTime deadline = MonoTime.currTime + dur!"msecs"(job.timeoutMs);

    Duration rem = deadline - MonoTime.currTime;
    if (rem <= Duration.zero) {
        return result;
    }

    Socket sock = null;
    try {
        sock = new Socket(addr.addressFamily, SocketType.STREAM, ProtocolType.TCP);
    } catch (Exception) {
        return result;
    }
    scope (exit) {
        if (sock !is null) {
            sock.close();
        }
    }

    try {
        long remMs = rem.total!"msecs";
        if (remMs < 1) {
            remMs = 1;
        }
        sock.setOption(SocketOptionLevel.SOCKET, SocketOption.SNDTIMEO, dur!"msecs"(remMs));
        sock.setOption(SocketOptionLevel.SOCKET, SocketOption.RCVTIMEO, dur!"msecs"(remMs));
        sock.connect(addr);

        string encodedId = percentEncode(job.id);
        string request = "GET /job/" ~ encodedId ~ " HTTP/1.1\r\nHost: " ~ hostHeader ~ "\r\nConnection: close\r\n\r\n";
        const(ubyte)[] reqBytes = cast(const(ubyte)[]) request;

        size_t sent = 0;
        while (sent < reqBytes.length) {
            rem = deadline - MonoTime.currTime;
            remMs = rem.total!"msecs";
            if (remMs <= 0) {
                return result;
            }
            sock.setOption(SocketOptionLevel.SOCKET, SocketOption.SNDTIMEO, dur!"msecs"(remMs));
            ptrdiff_t n = sock.send(reqBytes[sent .. $]);
            if (n < 0) {
                if (errno == EINTR) {
                    continue;
                }
                return result;
            }
            if (n == 0) {
                return result;
            }
            sent += cast(size_t) n;
        }

        ubyte[] resp;
        resp.reserve(1024);
        ubyte[4096] chunk;

        for (;;) {
            rem = deadline - MonoTime.currTime;
            remMs = rem.total!"msecs";
            if (remMs <= 0) {
                return result;
            }
            sock.setOption(SocketOptionLevel.SOCKET, SocketOption.RCVTIMEO, dur!"msecs"(remMs));
            ptrdiff_t n = sock.receive(chunk[]);
            if (n > 0) {
                resp ~= chunk[0 .. cast(size_t) n];
            } else if (n == 0) {
                break;
            } else {
                if (errno == EINTR) {
                    continue;
                }
                return result;
            }
        }

        size_t hdrEnd = 0;
        size_t bodyStart = 0;
        bool foundSep = false;
        for (size_t i = 0; i + 3 < resp.length; i++) {
            if (resp[i] == '\r' && resp[i + 1] == '\n' && resp[i + 2] == '\r' && resp[i + 3] == '\n') {
                hdrEnd = i;
                bodyStart = i + 4;
                foundSep = true;
                break;
            }
        }
        if (!foundSep) {
            for (size_t i = 0; i + 1 < resp.length; i++) {
                if (resp[i] == '\n' && resp[i + 1] == '\n') {
                    hdrEnd = i;
                    bodyStart = i + 2;
                    foundSep = true;
                    break;
                }
            }
        }
        if (!foundSep) {
            return result;
        }

        string hdrFirstLine = cast(string) resp[0 .. hdrEnd];
        ptrdiff_t sp1 = hdrFirstLine.indexOf(' ');
        if (sp1 < 0) {
            return result;
        }
        size_t p = cast(size_t) sp1;
        while (p < hdrFirstLine.length && hdrFirstLine[p] == ' ') {
            p++;
        }
        size_t pEnd = p;
        while (pEnd < hdrFirstLine.length && hdrFirstLine[pEnd] >= '0' && hdrFirstLine[pEnd] <= '9') {
            pEnd++;
        }
        if (pEnd == p) {
            return result;
        }
        long statusCode = to!long(hdrFirstLine[p .. pEnd]);
        if (statusCode != 200) {
            result.kind = OutcomeKind.httpError;
            result.detail = statusCode;
            return result;
        }

        const(ubyte)[] bodySlice = resp[bodyStart .. $];
        if (headerContainsChunked(resp[0 .. hdrEnd])) {
            const(ubyte)[] decoded;
            if (!decodeChunked(bodySlice, decoded)) {
                return result;
            }
            bodySlice = decoded;
        }

        string bodyText = strip(cast(string) bodySlice);
        if (bodyText.length > 0) {
            result.detail = to!long(bodyText);
            result.kind = OutcomeKind.ok;
        }
    } catch (Exception) {
        return result;
    }

    return result;
}

void parseBaseUrl(string baseUrl, out string host, out string port, out string hostHeader) {
    string s = baseUrl;
    if (s.startsWith("http://")) {
        s = s[7 .. $];
    }
    ptrdiff_t slash = s.indexOf('/');
    string authority = slash >= 0 ? s[0 .. slash] : s;
    ptrdiff_t colon = authority.indexOf(':');
    if (colon >= 0) {
        host = authority[0 .. colon];
        port = authority[colon + 1 .. $];
        hostHeader = host ~ ":" ~ port;
    } else {
        host = authority;
        port = "80";
        hostHeader = host ~ ":80";
    }
}

void main(string[] args) {
    if (args.length < 3) {
        stderr.writeln("Usage: program <base_url> <jobs_file> <concurrency>");
        exit(1);
    }

    version (Posix) {
        signal(SIGPIPE, SIG_IGN);
    }

    string baseUrl = args[1];
    string jobsPath = args[2];
    size_t concurrency = 4;
    if (args.length > 3) {
        long parsed = to!long(args[3]);
        concurrency = parsed > 1 ? cast(size_t) parsed : 1;
    }

    string host;
    string port;
    string hostHeader;
    parseBaseUrl(baseUrl, host, port, hostHeader);

    Address[] addrs = getAddress(host, port);
    if (addrs.length == 0) {
        stderr.writefln("Failed to resolve %s:%s", host, port);
        exit(1);
    }
    Address targetAddr = addrs[0];

    string content = readText(jobsPath);
    Job[] jobs;
    foreach (rawLine; content.splitLines()) {
        string line = strip(rawLine);
        if (line.length == 0 || line[0] == '#') {
            continue;
        }
        size_t i = 0;
        while (i < line.length && line[i] != ' ' && line[i] != '\t') {
            i++;
        }
        string id = line[0 .. i];
        while (i < line.length && (line[i] == ' ' || line[i] == '\t')) {
            i++;
        }
        if (i < line.length) {
            long timeoutMs = to!long(strip(line[i .. $]));
            jobs ~= Job(id, timeoutMs);
        }
    }

    JobResult[] results = new JobResult[jobs.length];
    if (jobs.length > 0) {
        auto sharedState = new SharedState(targetAddr, hostHeader, jobs, results);
        size_t workerCount = min(concurrency, jobs.length);
        Thread[] threads = new Thread[workerCount];

        foreach (w; 0 .. workerCount) {
            threads[w] = new Thread({
                for (;;) {
                    size_t idx = 0;
                    sharedState.lock.lock();
                    idx = sharedState.nextIndex;
                    if (idx < sharedState.jobs.length) {
                        sharedState.nextIndex++;
                    }
                    sharedState.lock.unlock();

                    if (idx >= sharedState.jobs.length) {
                        break;
                    }
                    sharedState.results[idx] = executeJob(
                        sharedState.addr,
                        sharedState.hostHeader,
                        sharedState.jobs[idx],
                    );
                }
            });
            threads[w].start();
        }

        foreach (t; threads) {
            t.join();
        }

        results.sort!((a, b) => a.id < b.id);
    }

    size_t completed = 0;
    size_t failed = 0;
    long checksum = 0;

    foreach (res; results) {
        final switch (res.kind) {
            case OutcomeKind.ok:
                completed++;
                checksum += res.detail;
                writefln("%s ok %d", res.id, res.detail);
                break;
            case OutcomeKind.httpError:
                failed++;
                writefln("%s http_error %d", res.id, res.detail);
                break;
            case OutcomeKind.timeout:
                failed++;
                writefln("%s timeout", res.id);
                break;
        }
    }
    writefln("completed %d failed %d checksum %d", completed, failed, checksum);
}
