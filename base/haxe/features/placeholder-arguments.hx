class Main {
    static function add(left:Int, right:Int):Int {
        return left + right;
    }

    static function subtract(left:Int, right:Int):Int {
        return left - right;
    }

    static function main() {
        final increment = add.bind(_, 1);
        final difference = subtract.bind(_, _);
        trace([1, 2, 3].map(increment));
        trace(difference(10, 4));
    }
}
