class Main {
    static function makeAdder(step:Int):(Int) -> Int {
        return function(value:Int):Int {
            return value + step;
        };
    }

    static function main() {
        final addFive = makeAdder(5);
        trace(addFive(7));
        trace(makeAdder(10)(3));
    }
}
