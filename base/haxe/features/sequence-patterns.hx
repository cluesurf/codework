class Main {
    static function endsSum(items:Array<Int>):Int {
        return switch (items) {
            case []: 0;
            case [only]: only;
            case values if (values.length >= 2):
                values[0] + values[values.length - 1];
            case _: 0;
        };
    }

    static function main() {
        trace(endsSum([10, 20, 30, 5]));
        trace(endsSum([9]));
        trace(endsSum([]));
    }
}
