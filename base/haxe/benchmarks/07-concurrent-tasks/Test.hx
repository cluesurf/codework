import Code.JobInput;
import Code.JobResult;

class Test {
    static function getArguments():Array<String> {
        #if js
        return js.Syntax.code("process.argv.slice(2)");
        #else
        return Sys.args();
        #end
    }

    static function printLine(text:String):Void {
        #if js
        js.Syntax.code("process.stdout.write({0} + '\\n')", text);
        #else
        Sys.println(text);
        #end
    }

    static function writeStderr(text:String):Void {
        #if js
        js.Syntax.code("process.stderr.write({0})", text);
        #else
        var stderr = Sys.stderr();
        stderr.writeString(text);
        stderr.flush();
        #end
    }

    static function exitProcess(code:Int):Void {
        #if js
        js.Syntax.code("process.exit({0})", code);
        #else
        Sys.exit(code);
        #end
    }

    static function readFileText(path:String):String {
        #if js
        return js.Syntax.code("require('fs').readFileSync({0}, 'utf8')", path);
        #else
        return sys.io.File.getContent(path);
        #end
    }

    static function nowMicroseconds():Float {
        #if js
        return js.Syntax.code("Number(process.hrtime.bigint()) / 1000.0");
        #else
        return haxe.Timer.stamp() * 1000000.0;
        #end
    }

    static function splitWhitespace(line:String):Array<String> {
        var parts:Array<String> = [];
        var index = 0;
        var totalLength = line.length;
        while (index < totalLength) {
            while (index < totalLength) {
                var code = StringTools.fastCodeAt(line, index);
                if (code != 32 && code != 9 && code != 10 && code != 13) {
                    break;
                }
                index++;
            }
            if (index >= totalLength) {
                break;
            }
            var start = index;
            while (index < totalLength) {
                var code = StringTools.fastCodeAt(line, index);
                if (code == 32 || code == 9 || code == 10 || code == 13) {
                    break;
                }
                index++;
            }
            parts.push(line.substr(start, index - start));
        }
        return parts;
    }

    public static function main():Void {
        var rawArguments = getArguments();
        var positional:Array<String> = [];
        var iterations = 1;
        var index = 0;
        while (index < rawArguments.length) {
            if (rawArguments[index] == "--iterations" && index + 1 < rawArguments.length) {
                var parsedIterations = Std.parseInt(rawArguments[index + 1]);
                if (parsedIterations != null && parsedIterations > 1) {
                    iterations = parsedIterations;
                }
                index += 2;
                continue;
            }
            positional.push(rawArguments[index]);
            index++;
        }

        if (positional.length < 3) {
            writeStderr("Usage: Test <base_url> <jobs_file> <concurrency>\n");
            exitProcess(1);
            return;
        }

        var baseUrl = positional[0];
        var jobsPath = positional[1];
        var parsedConcurrency = Std.parseInt(positional[2]);
        var concurrency = parsedConcurrency != null && parsedConcurrency > 1 ? parsedConcurrency : 1;

        var jobs:Array<JobInput> = [];
        var content = readFileText(jobsPath);
        for (rawLine in content.split("\n")) {
            var line = StringTools.trim(rawLine);
            if (line.length == 0 || StringTools.startsWith(line, "#")) {
                continue;
            }
            var parts = splitWhitespace(line);
            if (parts.length >= 2) {
                var parsedTimeout = Std.parseInt(parts[1]);
                var timeoutMilliseconds = parsedTimeout != null && parsedTimeout > 0 ? parsedTimeout : 1;
                jobs.push(new JobInput(parts[0], timeoutMilliseconds));
            }
        }

        var startedAt = nowMicroseconds();
        function runRemaining(remaining:Int):Void {
            Code.runAllJobs(baseUrl, jobs, concurrency, function(results:Array<JobResult>):Void {
                if (remaining > 1) {
                    runRemaining(remaining - 1);
                    return;
                }
                var elapsed = nowMicroseconds() - startedAt;
                if (elapsed < 0.0) {
                    elapsed = 0.0;
                }
                var computeMicroseconds = Std.int(Math.ffloor(elapsed / iterations + 0.5));
                writeStderr("CODEWORK_COMPUTE_US=" + computeMicroseconds + "\n");
                printLine(Code.formatResults(results));
            });
        }

        runRemaining(iterations);
    }
}
