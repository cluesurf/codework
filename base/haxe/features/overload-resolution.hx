class Main {
    overload extern inline static function describe(value:Int):String {
        return 'int: $value';
    }

    overload extern inline static function describe(value:String):String {
        return 'text: $value';
    }

    overload extern inline static function describe(first:Int, second:Int):String {
        return 'pair: ${first + second}';
    }

    static function main() {
        trace(describe(42));
        trace(describe("hi"));
        trace(describe(3, 4));
    }
}
