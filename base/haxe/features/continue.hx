class Main {
    static function sumPositive(items:Array<Int>):Int {
        var total = 0;
        for (item in items) {
            if (item < 0) {
                continue;
            }
            total += item;
        }
        return total;
    }

    static function main() {
        trace(sumPositive([3, -1, 4, -2, 5]));
        trace(sumPositive([-5, -1]));
    }
}
