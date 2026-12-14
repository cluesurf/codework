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

        if (positional.length < 1) {
            writeStderr("Usage: Test <input_file>\n");
            exitProcess(1);
            return;
        }

        var content = readFileText(positional[0]);
        var expressions:Array<String> = [];
        for (rawLine in content.split("\n")) {
            var line = StringTools.trim(rawLine);
            if (line.length == 0 || StringTools.startsWith(line, "#")) {
                continue;
            }
            expressions.push(line);
        }

        var startedAt = nowMicroseconds();
        var output = "";
        for (_ in 0...iterations) {
            output = Code.evaluateLines(expressions);
        }
        var elapsed = nowMicroseconds() - startedAt;
        if (elapsed < 0.0) {
            elapsed = 0.0;
        }
        var computeMicroseconds = Std.int(Math.ffloor(elapsed / iterations + 0.5));
        writeStderr("CODEWORK_COMPUTE_US=" + computeMicroseconds + "\n");
        printLine(output);
    }
}
