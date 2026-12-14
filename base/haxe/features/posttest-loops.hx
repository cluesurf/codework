class Main {
    static function countDigits(n:Int):Int {
        var value = n < 0 ? -n : n;
        var digits = 0;
        do {
            value = Std.int(value / 10);
            digits++;
        } while (value != 0);
        return digits;
    }

    static function main() {
        trace(countDigits(0));
        trace(countDigits(4096));
    }
}
