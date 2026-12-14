import haxe.Int64;
import haxe.io.Bytes;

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

    static function writeFileBytes(path:String, bytes:Bytes):Void {
        #if js
        js.Syntax.code("require('fs').writeFileSync({0}, Buffer.from({1}, 0, {2}))", path, bytes.getData(), bytes.length);
        #else
        sys.io.File.saveBytes(path, bytes);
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

        if (positional.length < 4) {
            writeStderr("Usage: Test <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n");
            exitProcess(1);
            return;
        }

        var inputPath = positional[0];
        var outputPath = positional[1];
        var parsedWidth = Std.parseInt(positional[2]);
        var parsedHeight = Std.parseInt(positional[3]);
        if (parsedWidth == null || parsedHeight == null || parsedWidth <= 0 || parsedHeight <= 0) {
            exitProcess(1);
            return;
        }
        var outputWidth = parsedWidth;
        var outputHeight = parsedHeight;
        var workers = 1;
        if (positional.length >= 5) {
            var parsedWorkers = Std.parseInt(positional[4]);
            if (parsedWorkers != null && parsedWorkers > 1) {
                workers = parsedWorkers;
            }
        }

        var rawBytes = readFileBytes(inputPath);
        var startedAt = nowMicroseconds();
        var output = Code.processImage(rawBytes, outputWidth, outputHeight, workers);
        for (_ in 1...iterations) {
            output = Code.processImage(rawBytes, outputWidth, outputHeight, workers);
        }
        var elapsed = nowMicroseconds() - startedAt;
        if (elapsed < 0.0) {
            elapsed = 0.0;
        }
        var computeMicroseconds = Std.int(Math.ffloor(elapsed / iterations + 0.5));
        writeStderr("CODEWORK_COMPUTE_US=" + computeMicroseconds + "\n");

        writeFileBytes(outputPath, output.pgmBytes);
        printLine(
            "dimensions "
            + outputWidth
            + "x"
            + outputHeight
            + " min "
            + output.minimumByte
            + " max "
            + output.maximumByte
            + " mean "
            + Code.formatFixed(output.mean, 4)
            + " sum "
            + Int64.toStr(output.pixelSum)
        );
    }
}
