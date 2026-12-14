class Main {
    static function applyTwice(operation:(Int) -> Int, value:Int):Int {
        return operation(operation(value));
    }

    static function main() {
        trace(applyTwice(x -> x + 3, 4));
        trace(applyTwice(x -> x * 2, 3));
    }
}
