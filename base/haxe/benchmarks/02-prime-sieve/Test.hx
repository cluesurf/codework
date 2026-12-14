import haxe.Int64;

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

        var limit = 1000000;
        if (positional.length >= 1) {
            var parsedLimit = Std.parseInt(positional[0]);
            if (parsedLimit != null) {
                limit = parsedLimit;
            }
        }

        var startedAt = nowMicroseconds();
        var result = Code.sievePrimes(limit);
        for (_ in 1...iterations) {
            result = Code.sievePrimes(limit);
        }
        var elapsed = nowMicroseconds() - startedAt;
        if (elapsed < 0.0) {
            elapsed = 0.0;
        }
        var computeMicroseconds = Std.int(Math.ffloor(elapsed / iterations + 0.5));
        writeStderr("CODEWORK_COMPUTE_US=" + computeMicroseconds + "\n");
        printLine(result.count + " " + result.lastPrime + " " + Int64.toStr(result.sum));
    }
}
