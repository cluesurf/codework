import haxe.ds.Vector;
import haxe.io.Bytes;

class Test {
    static var inputBytes:Bytes;
    static var cursor:Int = 0;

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

    static function readFileBytes(path:String):Bytes {
        #if js
        var view:js.lib.Uint8Array = js.Syntax.code(
            "(function(filePath){var buffer=require('fs').readFileSync(filePath);return new Uint8Array(buffer.buffer.slice(buffer.byteOffset, buffer.byteOffset + buffer.byteLength));})({0})",
            path
        );
        return Bytes.ofData(view.buffer);
        #else
        return sys.io.File.getBytes(path);
        #end
    }

    static function nowMicroseconds():Float {
        #if js
        return js.Syntax.code("Number(process.hrtime.bigint()) / 1000.0");
        #else
        return haxe.Timer.stamp() * 1000000.0;
        #end
    }

    static function nextToken():String {
        var totalLength = inputBytes.length;
        while (cursor < totalLength) {
            var byte = inputBytes.get(cursor);
            if (byte != 32 && byte != 9 && byte != 10 && byte != 13) {
                break;
            }
            cursor++;
        }
        if (cursor >= totalLength) {
            return null;
        }
        var start = cursor;
        while (cursor < totalLength) {
            var byte = inputBytes.get(cursor);
            if (byte == 32 || byte == 9 || byte == 10 || byte == 13) {
                break;
            }
            cursor++;
        }
        return inputBytes.getString(start, cursor - start);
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

        inputBytes = readFileBytes(positional[0]);
        cursor = 0;

        var sizeToken = nextToken();
        if (sizeToken == null) {
            exitProcess(1);
            return;
        }
        var parsedSize = Std.parseInt(sizeToken);
        if (parsedSize == null || parsedSize <= 0) {
            exitProcess(1);
            return;
        }
        var size = parsedSize;
        var count = size * size;

        var left = new Vector<Float>(count);
        var right = new Vector<Float>(count);
        for (slot in 0...count) {
            var token = nextToken();
            if (token == null) {
                exitProcess(1);
                return;
            }
            left[slot] = Std.parseFloat(token);
        }
        for (slot in 0...count) {
            var token = nextToken();
            if (token == null) {
                exitProcess(1);
                return;
            }
            right[slot] = Std.parseFloat(token);
        }

        var startedAt = nowMicroseconds();
        var summary = Code.summarize(size, Code.multiply(size, left, right));
        for (_ in 1...iterations) {
            summary = Code.summarize(size, Code.multiply(size, left, right));
        }
        var elapsed = nowMicroseconds() - startedAt;
        if (elapsed < 0.0) {
            elapsed = 0.0;
        }
        var computeMicroseconds = Std.int(Math.ffloor(elapsed / iterations + 0.5));
        writeStderr("CODEWORK_COMPUTE_US=" + computeMicroseconds + "\n");

        printLine("size " + summary.size);
        printLine("trace " + Code.formatFixed(summary.trace, 6));
        printLine("sum " + Code.formatFixed(summary.sum, 6));
        printLine(
            "corners "
            + Code.formatFixed(summary.first, 6)
            + " "
            + Code.formatFixed(summary.middle, 6)
            + " "
            + Code.formatFixed(summary.last, 6)
        );
    }
}
