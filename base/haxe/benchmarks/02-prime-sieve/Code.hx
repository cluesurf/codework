import haxe.Int64;
import haxe.io.Bytes;

class SieveResult {
    public var count:Int;
    public var lastPrime:Int;
    public var sum:Int64;

    public function new(count:Int, lastPrime:Int, sum:Int64) {
        this.count = count;
        this.lastPrime = lastPrime;
        this.sum = sum;
    }
}

class Code {
    public static function sievePrimes(limit:Int):SieveResult {
        if (limit < 2) {
            return new SieveResult(0, 0, Int64.ofInt(0));
        }

        var isPrime = Bytes.alloc(limit + 1);
        isPrime.fill(0, limit + 1, 1);
        isPrime.set(0, 0);
        isPrime.set(1, 0);

        var root = Std.int(Math.sqrt(limit));
        var factor = 2;
        while (factor <= root) {
            if (isPrime.get(factor) != 0) {
                var multiple = factor * factor;
                while (multiple <= limit) {
                    isPrime.set(multiple, 0);
                    multiple += factor;
                }
            }
            factor++;
        }

        var count = 0;
        var lastPrime = 0;
        var sum = Int64.ofInt(0);
        for (number in 2...(limit + 1)) {
            if (isPrime.get(number) != 0) {
                count++;
                lastPrime = number;
                sum = Int64.add(sum, Int64.ofInt(number));
            }
        }

        return new SieveResult(count, lastPrime, sum);
    }
}
