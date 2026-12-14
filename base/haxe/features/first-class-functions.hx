class Main {
    static function addOne(value:Int):Int {
        return value + 1;
    }

    static function square(value:Int):Int {
        return value * value;
    }

    static function applyAll(operations:Array<(Int) -> Int>, initial:Int):Int {
        var current = initial;
        for (operation in operations) {
            current = operation(current);
        }
        return current;
    }

    static function main() {
        trace(applyAll([addOne, square], 3));
    }
}
