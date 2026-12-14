class Main {
    static function stringLengthOrMinusOne(value:Any):Int {
        final text = Std.downcast(value, String);
        return text != null ? text.length : -1;
    }

    static function main() {
        trace(stringLengthOrMinusOne("hello"));
        trace(stringLengthOrMinusOne(42));
    }
}
