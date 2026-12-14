class Main {
    static function parity(value:Int):String {
        final label = if (value % 2 == 0) "even" else "odd";
        return label;
    }

    static function main() {
        trace(parity(4));
        trace(parity(7));
    }
}
