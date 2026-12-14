class Main {
    static function sumThree(first:Int, second:Int, third:Int):Int {
        return first + second + third;
    }

    static function sumRest(...values:Int):Int {
        var total = 0;
        for (value in values) {
            total += value;
        }
        return total;
    }

    static function main() {
        final numbers = [4, 5, 6];
        final fixedResult:Int = Reflect.callMethod(null, sumThree, numbers);
        trace(fixedResult);
        trace(sumRest(...[10, -3, 2]));
    }
}
