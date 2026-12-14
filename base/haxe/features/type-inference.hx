class Main {
    static function sumDoubled():Int {
        final numbers = [1, 2, 3];
        final doubled = numbers.map(value -> value * 2);
        var total = 0;
        for (value in doubled) {
            total += value;
        }
        return total;
    }

    static function main() {
        trace(sumDoubled());
    }
}
