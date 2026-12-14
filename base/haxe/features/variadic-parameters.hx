class Main {
    static function sumAll(...values:Int):Int {
        var total = 0;
        for (value in values) {
            total += value;
        }
        return total;
    }

    static function main() {
        trace(sumAll(1, 2, 3, 4));
        trace(sumAll());
    }
}
