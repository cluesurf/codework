import haxe.Int64;
#if !js
import haxe.Timer;
import haxe.io.Bytes;
import haxe.io.BytesBuffer;
import haxe.io.Eof;
import sys.net.Host;
import sys.net.Socket;
import sys.thread.Deque;
import sys.thread.Mutex;
import sys.thread.Thread;
#end

class JobInput {
    public var id:String;
    public var timeoutMilliseconds:Int;

    public function new(id:String, timeoutMilliseconds:Int) {
        this.id = id;
        this.timeoutMilliseconds = timeoutMilliseconds;
    }
}

class JobResult {
    public var id:String;
    public var status:String;
    public var detail:Int64;

    public function new(id:String, status:String, detail:Int64) {
        this.id = id;
        this.status = status;
        this.detail = detail;
    }
}

#if !js
class ParsedUrl {
    public var host:String;
    public var port:Int;
    public var basePath:String;
    public var hostHeader:String;

    public function new(host:String, port:Int, basePath:String, hostHeader:String) {
        this.host = host;
        this.port = port;
        this.basePath = basePath;
        this.hostHeader = hostHeader;
    }
}
#end

class Code {
    static function stripTrailingSlashes(url:String):String {
        var trimmed = url;
        while (trimmed.length > 0 && StringTools.endsWith(trimmed, "/")) {
            trimmed = trimmed.substr(0, trimmed.length - 1);
        }
        return trimmed;
    }

    #if !js
    static function parseBaseUrl(baseUrl:String):ParsedUrl {
        var remainder = stripTrailingSlashes(baseUrl);
        if (StringTools.startsWith(remainder, "http://")) {
            remainder = remainder.substr(7);
        } else if (StringTools.startsWith(remainder, "https://")) {
            remainder = remainder.substr(8);
        }

        var slashIndex = remainder.indexOf("/");
        var authority = slashIndex >= 0 ? remainder.substr(0, slashIndex) : remainder;
        var basePath = slashIndex >= 0 ? remainder.substr(slashIndex) : "";

        var colonIndex = authority.lastIndexOf(":");
        var host = authority;
        var port = 80;
        if (colonIndex >= 0) {
            host = authority.substr(0, colonIndex);
            var parsedPort = Std.parseInt(authority.substr(colonIndex + 1));
            if (parsedPort != null && parsedPort > 0) {
                port = parsedPort;
            }
        }
        return new ParsedUrl(host, port, basePath, authority);
    }

    static function executeHttpJob(resolvedHost:Host, parsedUrl:ParsedUrl, job:JobInput):JobResult {
        var timeoutMilliseconds = job.timeoutMilliseconds > 1 ? job.timeoutMilliseconds : 1;
        var timeoutSeconds = timeoutMilliseconds / 1000.0;
        var deadline = Timer.stamp() + timeoutSeconds;
        var requestPath = parsedUrl.basePath + "/job/" + StringTools.urlEncode(job.id);
        var socket:Socket = null;
        var timedOut = false;
        var responseBuffer = new BytesBuffer();

        try {
            socket = new Socket();
            socket.setTimeout(timeoutSeconds);
            socket.connect(resolvedHost, parsedUrl.port);
            socket.setTimeout(timeoutSeconds);

            var requestText = "GET "
                + requestPath
                + " HTTP/1.1\r\nHost: "
                + parsedUrl.hostHeader
                + "\r\nConnection: close\r\n\r\n";
            socket.output.writeString(requestText);
            socket.output.flush();

            var chunk = Bytes.alloc(4096);
            try {
                while (true) {
                    var remaining = deadline - Timer.stamp();
                    if (remaining <= 0.001) {
                        timedOut = true;
                        break;
                    }
                    socket.setTimeout(remaining);
                    var count = socket.input.readBytes(chunk, 0, chunk.length);
                    if (count <= 0) {
                        break;
                    }
                    responseBuffer.addBytes(chunk, 0, count);
                }
            } catch (_:Eof) {
                // Clean completion when the server closes the HTTP/1.1 connection.
            }
        } catch (_:Dynamic) {
            timedOut = true;
        }

        if (socket != null) {
            try {
                socket.close();
            } catch (_:Dynamic) {}
        }

        if (timedOut || responseBuffer.length == 0) {
            return new JobResult(job.id, "timeout", Int64.ofInt(0));
        }

        var responseText = responseBuffer.getBytes().toString();
        var separatorIndex = responseText.indexOf("\r\n\r\n");
        var separatorLength = 4;
        if (separatorIndex < 0) {
            separatorIndex = responseText.indexOf("\n\n");
            separatorLength = 2;
        }
        if (separatorIndex < 0) {
            return new JobResult(job.id, "timeout", Int64.ofInt(0));
        }

        var headerText = responseText.substr(0, separatorIndex);
        var firstNewline = headerText.indexOf("\n");
        var statusLine = firstNewline >= 0 ? headerText.substr(0, firstNewline) : headerText;
        var statusParts = StringTools.trim(statusLine).split(" ");
        var statusCode = statusParts.length >= 2 ? Std.parseInt(statusParts[1]) : null;
        if (statusCode == null) {
            return new JobResult(job.id, "timeout", Int64.ofInt(0));
        }
        if (statusCode != 200) {
            return new JobResult(job.id, "http_error", Int64.ofInt(statusCode));
        }

        var bodyText = StringTools.trim(responseText.substr(separatorIndex + separatorLength));
        try {
            var value = Int64.parseString(bodyText);
            return new JobResult(job.id, "ok", value);
        } catch (_:Dynamic) {
            return new JobResult(job.id, "timeout", Int64.ofInt(0));
        }
    }
    #else
    static function executeHttpJobJs(
        agent:Dynamic,
        baseUrl:String,
        job:JobInput,
        onDone:JobResult->Void
    ):Void {
        var url = baseUrl + "/job/" + StringTools.urlEncode(job.id);
        var timeoutMilliseconds = job.timeoutMilliseconds > 1 ? job.timeoutMilliseconds : 1;
        js.Syntax.code("
            (function(http, agent, requestUrl, timeoutMilliseconds, finish) {
                var settled = false;
                var request = null;
                var timer = setTimeout(function() {
                    if (!settled) {
                        settled = true;
                        if (request) { request.destroy(); }
                        finish('timeout', '0');
                    }
                }, timeoutMilliseconds);
                request = http.get(requestUrl, { agent: agent }, function(response) {
                    var statusCode = response.statusCode || 0;
                    if (statusCode !== 200) {
                        response.resume();
                        clearTimeout(timer);
                        if (!settled) {
                            settled = true;
                            finish('http_error', String(statusCode));
                        }
                        return;
                    }
                    var body = '';
                    response.setEncoding('utf8');
                    response.on('data', function(chunk) { body += chunk; });
                    response.on('end', function() {
                        clearTimeout(timer);
                        if (!settled) {
                            settled = true;
                            finish('ok', body.trim());
                        }
                    });
                    response.on('error', function() {
                        clearTimeout(timer);
                        if (!settled) {
                            settled = true;
                            finish('timeout', '0');
                        }
                    });
                });
                request.on('error', function() {
                    clearTimeout(timer);
                    if (!settled) {
                        settled = true;
                        finish('timeout', '0');
                    }
                });
            })(require('http'), {0}, {1}, {2}, {3})
        ", agent, url, timeoutMilliseconds, function(status:String, detailText:String):Void {
            try {
                var detail = detailText != null && detailText.length > 0
                    ? Int64.parseString(detailText)
                    : Int64.ofInt(0);
                onDone(new JobResult(job.id, status, detail));
            } catch (_:Dynamic) {
                onDone(new JobResult(job.id, "timeout", Int64.ofInt(0)));
            }
        });
    }
    #end

    public static function runAllJobs(
        baseUrl:String,
        jobs:Array<JobInput>,
        concurrency:Int,
        onComplete:Array<JobResult>->Void
    ):Void {
        if (jobs.length == 0) {
            onComplete([]);
            return;
        }

        var boundedConcurrency = concurrency > 1 ? concurrency : 1;
        var workerCount = boundedConcurrency < jobs.length ? boundedConcurrency : jobs.length;
        var cleanBaseUrl = stripTrailingSlashes(baseUrl);

        #if !js
        var parsedUrl = parseBaseUrl(cleanBaseUrl);
        var resolvedHost = new Host(parsedUrl.host);
        var results:Array<JobResult> = [for (_ in 0...jobs.length) null];
        var nextIndex = 0;
        var indexMutex = new Mutex();
        var resultMutex = new Mutex();
        var doneQueue = new Deque<Int>();

        for (_ in 0...workerCount) {
            Thread.create(function():Void {
                while (true) {
                    indexMutex.acquire();
                    var current = nextIndex;
                    nextIndex++;
                    indexMutex.release();

                    if (current >= jobs.length) {
                        break;
                    }

                    var outcome = executeHttpJob(resolvedHost, parsedUrl, jobs[current]);
                    resultMutex.acquire();
                    results[current] = outcome;
                    resultMutex.release();
                }
                doneQueue.add(1);
            });
        }

        for (_ in 0...workerCount) {
            doneQueue.pop(true);
        }

        onComplete(results);
        #else
        var agent:Dynamic = js.Syntax.code(
            "new (require('http').Agent)({ keepAlive: false, maxSockets: {0} })",
            workerCount
        );
        var results:Array<JobResult> = [for (_ in 0...jobs.length) null];
        var nextIndex = 0;
        var remainingWorkers = workerCount;

        function stepWorker():Void {
            if (nextIndex >= jobs.length) {
                remainingWorkers--;
                if (remainingWorkers == 0) {
                    js.Syntax.code("{0}.destroy()", agent);
                    onComplete(results);
                }
                return;
            }
            var current = nextIndex;
            nextIndex++;
            executeHttpJobJs(agent, cleanBaseUrl, jobs[current], function(outcome:JobResult):Void {
                results[current] = outcome;
                stepWorker();
            });
        }

        for (_ in 0...workerCount) {
            stepWorker();
        }
        #end
    }

    public static function formatResults(results:Array<JobResult>):String {
        var sorted = results.copy();
        sorted.sort(function(left:JobResult, right:JobResult):Int {
            return left.id < right.id ? -1 : (left.id > right.id ? 1 : 0);
        });

        var okCount = 0;
        var failCount = 0;
        var checksum = Int64.ofInt(0);
        var buffer = new StringBuf();

        for (item in sorted) {
            if (item.status == "ok") {
                okCount++;
                checksum = Int64.add(checksum, item.detail);
                buffer.add(item.id);
                buffer.add(" ok ");
                buffer.add(Int64.toStr(item.detail));
                buffer.add("\n");
            } else if (item.status == "http_error") {
                failCount++;
                buffer.add(item.id);
                buffer.add(" http_error ");
                buffer.add(Int64.toStr(item.detail));
                buffer.add("\n");
            } else {
                failCount++;
                buffer.add(item.id);
                buffer.add(" timeout\n");
            }
        }

        buffer.add("completed ");
        buffer.add(okCount);
        buffer.add(" failed ");
        buffer.add(failCount);
        buffer.add(" checksum ");
        buffer.add(Int64.toStr(checksum));
        return buffer.toString();
    }
}
