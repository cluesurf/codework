class Main {
    static function makeAdder(offset:Int):(Int) -> Int {
        return value -> value + offset;
    }

    static function main() {
        final addSeven = makeAdder(7);
        final addTen = makeAdder(10);
        trace(addSeven(5));
        trace(addTen(5));
    }
}
