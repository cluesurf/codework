import haxe.Int64;
import haxe.ds.Vector;
import haxe.io.Bytes;
#if (!js && !cpp)
import sys.thread.Deque;
import sys.thread.Thread;
#end

class ImageOutput {
    public var pgmBytes:Bytes;
    public var minimumByte:Int;
    public var maximumByte:Int;
    public var mean:Float;
    public var pixelSum:Int64;

    public function new(
        pgmBytes:Bytes,
        minimumByte:Int,
        maximumByte:Int,
        mean:Float,
        pixelSum:Int64
    ) {
        this.pgmBytes = pgmBytes;
        this.minimumByte = minimumByte;
        this.maximumByte = maximumByte;
        this.mean = mean;
        this.pixelSum = pixelSum;
    }
}

class P6Header {
    public var width:Int;
    public var height:Int;
    public var offset:Int;

    public function new(width:Int, height:Int, offset:Int) {
        this.width = width;
        this.height = height;
        this.offset = offset;
    }
}

class Code {
    static function clampInt(value:Int, lower:Int, upper:Int):Int {
        if (value < lower) {
            return lower;
        }
        if (value > upper) {
            return upper;
        }
        return value;
    }

    #if (!js && !cpp)
    static function spawnStripe(
        startRow:Int,
        endRow:Int,
        task:Int->Int->Void,
        doneQueue:Deque<Int>
    ):Void {
        Thread.create(function():Void {
            task(startRow, endRow);
            doneQueue.add(1);
        });
    }
    #end

    static function runRowStripes(workerCount:Int, rowCount:Int, task:Int->Int->Void):Void {
        #if (!js && !cpp)
        if (workerCount > 1 && rowCount >= 32) {
            var stripes = workerCount < rowCount ? workerCount : rowCount;
            var doneQueue = new Deque<Int>();
            for (stripe in 0...stripes) {
                var startRow = Std.int((stripe * rowCount) / stripes);
                var endRow = Std.int(((stripe + 1) * rowCount) / stripes);
                spawnStripe(startRow, endRow, task, doneQueue);
            }
            for (_ in 0...stripes) {
                doneQueue.pop(true);
            }
            return;
        }
        #end
        task(0, rowCount);
    }

    static function parseP6Header(raw:Bytes):P6Header {
        var index = 0;
        var totalLength = raw.length;
        var tokens:Array<String> = [];

        while (tokens.length < 4 && index < totalLength) {
            while (index < totalLength) {
                var byte = raw.get(index);
                if (byte != 32 && byte != 9 && byte != 10 && byte != 13) {
                    break;
                }
                index++;
            }
            if (index < totalLength && raw.get(index) == 35) {
                while (index < totalLength && raw.get(index) != 10) {
                    index++;
                }
                continue;
            }
            var start = index;
            while (index < totalLength) {
                var byte = raw.get(index);
                if (byte == 32 || byte == 9 || byte == 10 || byte == 13 || byte == 35) {
                    break;
                }
                index++;
            }
            if (index > start) {
                tokens.push(raw.getString(start, index - start));
            }
        }

        if (tokens.length < 4 || tokens[0] != "P6") {
            throw new haxe.Exception("Expected binary P6 PPM header");
        }
        var width = Std.parseInt(tokens[1]);
        var height = Std.parseInt(tokens[2]);
        var maximumValue = Std.parseInt(tokens[3]);
        if (width == null || height == null || maximumValue != 255) {
            throw new haxe.Exception("Expected binary P6 PPM with maxval 255");
        }
        return new P6Header(width, height, index + 1);
    }

    public static function formatFixed(value:Float, decimals:Int):String {
        var normalized = Math.abs(value) < 1e-12 ? 0.0 : value;
        var negative = normalized < 0.0;
        var magnitude = negative ? -normalized : normalized;
        var scale = Math.pow(10.0, decimals);
        var whole = Math.ffloor(magnitude);
        var fraction = Math.ffloor((magnitude - whole) * scale + 0.5);
        if (fraction >= scale) {
            whole += 1.0;
            fraction -= scale;
        }
        if (whole == 0.0 && fraction == 0.0) {
            negative = false;
        }

        var wholeText = "";
        if (whole == 0.0) {
            wholeText = "0";
        } else {
            var remaining = whole;
            while (remaining > 0.0) {
                var next = Math.ffloor(remaining / 10.0);
                var digit = Std.int(remaining - next * 10.0);
                wholeText = Std.string(digit) + wholeText;
                remaining = next;
            }
        }

        var fractionText = StringTools.lpad(Std.string(Std.int(fraction)), "0", decimals);
        return (negative ? "-" : "") + wholeText + "." + fractionText;
    }

    public static function processImage(
        raw:Bytes,
        outputWidth:Int,
        outputHeight:Int,
        workers:Int
    ):ImageOutput {
        var header = parseP6Header(raw);
        var inputWidth = header.width;
        var inputHeight = header.height;
        var dataOffset = header.offset;
        var inputCount = inputWidth * inputHeight;

        var grayscale = new Vector<Float>(inputCount);
        for (index in 0...inputCount) {
            var pixelOffset = dataOffset + index * 3;
            var red = raw.get(pixelOffset);
            var green = raw.get(pixelOffset + 1);
            var blue = raw.get(pixelOffset + 2);
            grayscale[index] = 0.299 * red + 0.587 * green + 0.114 * blue;
        }

        var workerCount = workers > 1 ? workers : 1;
        var outputCount = outputWidth * outputHeight;
        var resized = new Vector<Float>(outputCount);
        var blurred = new Vector<Float>(outputCount);
        var edges = new Vector<Float>(outputCount);
        var weights = Vector.fromArrayCopy([1.0, 4.0, 6.0, 4.0, 1.0]);

        runRowStripes(workerCount, outputHeight, function(startRow:Int, endRow:Int):Void {
            for (destinationY in startRow...endRow) {
                var sourceY = outputHeight > 1
                    ? ((destinationY : Float) * (inputHeight - 1)) / (outputHeight - 1)
                    : 0.0;
                var y0 = Math.floor(sourceY);
                var y1 = y0 + 1 < inputHeight ? y0 + 1 : inputHeight - 1;
                var fractionY = sourceY - y0;
                var oneMinusY = 1.0 - fractionY;
                var rowY0 = y0 * inputWidth;
                var rowY1 = y1 * inputWidth;
                var destinationRow = destinationY * outputWidth;
                for (destinationX in 0...outputWidth) {
                    var sourceX = outputWidth > 1
                        ? ((destinationX : Float) * (inputWidth - 1)) / (outputWidth - 1)
                        : 0.0;
                    var x0 = Math.floor(sourceX);
                    var x1 = x0 + 1 < inputWidth ? x0 + 1 : inputWidth - 1;
                    var fractionX = sourceX - x0;
                    var oneMinusX = 1.0 - fractionX;
                    resized[destinationRow + destinationX] =
                        oneMinusX * oneMinusY * grayscale[rowY0 + x0]
                        + fractionX * oneMinusY * grayscale[rowY0 + x1]
                        + oneMinusX * fractionY * grayscale[rowY1 + x0]
                        + fractionX * fractionY * grayscale[rowY1 + x1];
                }
            }
        });

        runRowStripes(workerCount, outputHeight, function(startRow:Int, endRow:Int):Void {
            for (y in startRow...endRow) {
                var destinationRow = y * outputWidth;
                for (x in 0...outputWidth) {
                    var accumulator = 0.0;
                    var kernelY = -2;
                    while (kernelY <= 2) {
                        var sampleRow = clampInt(y + kernelY, 0, outputHeight - 1) * outputWidth;
                        var weightY = weights[kernelY + 2];
                        var kernelX = -2;
                        while (kernelX <= 2) {
                            var sampleX = clampInt(x + kernelX, 0, outputWidth - 1);
                            accumulator += resized[sampleRow + sampleX] * weightY * weights[kernelX + 2];
                            kernelX++;
                        }
                        kernelY++;
                    }
                    blurred[destinationRow + x] = accumulator / 256.0;
                }
            }
        });

        runRowStripes(workerCount, outputHeight, function(startRow:Int, endRow:Int):Void {
            for (y in startRow...endRow) {
                var rowAbove = clampInt(y - 1, 0, outputHeight - 1) * outputWidth;
                var rowCenter = y * outputWidth;
                var rowBelow = clampInt(y + 1, 0, outputHeight - 1) * outputWidth;
                for (x in 0...outputWidth) {
                    var left = clampInt(x - 1, 0, outputWidth - 1);
                    var right = clampInt(x + 1, 0, outputWidth - 1);
                    var gradientX =
                        -blurred[rowAbove + left] + blurred[rowAbove + right]
                        - 2.0 * blurred[rowCenter + left] + 2.0 * blurred[rowCenter + right]
                        - blurred[rowBelow + left] + blurred[rowBelow + right];
                    var gradientY =
                        -blurred[rowAbove + left] - 2.0 * blurred[rowAbove + x] - blurred[rowAbove + right]
                        + blurred[rowBelow + left] + 2.0 * blurred[rowBelow + x] + blurred[rowBelow + right];
                    edges[rowCenter + x] = Math.sqrt(gradientX * gradientX + gradientY * gradientY);
                }
            }
        });

        var minimumValue = outputCount > 0 ? edges[0] : 0.0;
        var maximumValue = outputCount > 0 ? edges[0] : 0.0;
        for (index in 1...outputCount) {
            var magnitude = edges[index];
            if (magnitude < minimumValue) {
                minimumValue = magnitude;
            }
            if (magnitude > maximumValue) {
                maximumValue = magnitude;
            }
        }

        var headerBytes = Bytes.ofString("P5\n" + outputWidth + " " + outputHeight + "\n255\n");
        var pgmBytes = Bytes.alloc(headerBytes.length + outputCount);
        pgmBytes.blit(0, headerBytes, 0, headerBytes.length);

        var span = maximumValue - minimumValue;
        var minimumByte = 255;
        var maximumByte = 0;
        var pixelSum = Int64.ofInt(0);
        var pixelSumFloat = 0.0;

        for (index in 0...outputCount) {
            var pixel = span < 1e-12
                ? 0
                : clampInt(Math.floor(((edges[index] - minimumValue) * 255.0) / span + 0.5), 0, 255);
            pgmBytes.set(headerBytes.length + index, pixel);
            if (pixel < minimumByte) {
                minimumByte = pixel;
            }
            if (pixel > maximumByte) {
                maximumByte = pixel;
            }
            pixelSum = Int64.add(pixelSum, Int64.ofInt(pixel));
            pixelSumFloat += pixel;
        }

        var mean = outputCount > 0 ? pixelSumFloat / outputCount : 0.0;
        return new ImageOutput(pgmBytes, minimumByte, maximumByte, mean, pixelSum);
    }
}
