import haxe.ds.Vector;

class MatrixSummary {
    public var size:Int;
    public var trace:Float;
    public var sum:Float;
    public var first:Float;
    public var middle:Float;
    public var last:Float;

    public function new(size:Int, trace:Float, sum:Float, first:Float, middle:Float, last:Float) {
        this.size = size;
        this.trace = trace;
        this.sum = sum;
        this.first = first;
        this.middle = middle;
        this.last = last;
    }
}

class Code {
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

    public static function multiply(size:Int, left:Vector<Float>, right:Vector<Float>):Vector<Float> {
        var count = size * size;
        var product = new Vector<Float>(count);
        for (index in 0...count) {
            product[index] = 0.0;
        }

        for (row in 0...size) {
            var rowOffset = row * size;
            for (pivot in 0...size) {
                var factor = left[rowOffset + pivot];
                var pivotOffset = pivot * size;
                for (column in 0...size) {
                    product[rowOffset + column] += factor * right[pivotOffset + column];
                }
            }
        }

        return product;
    }

    public static function summarize(size:Int, product:Vector<Float>):MatrixSummary {
        var count = size * size;
        var trace = 0.0;
        for (index in 0...size) {
            trace += product[index * size + index];
        }
        var sum = 0.0;
        for (index in 0...count) {
            sum += product[index];
        }
        var middle = size >> 1;
        return new MatrixSummary(
            size,
            trace,
            sum,
            product[0],
            product[middle * size + middle],
            product[count - 1]
        );
    }
}
