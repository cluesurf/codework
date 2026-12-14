class Main {
    static function describeAny(value:Any):String {
        return if (Std.isOfType(value, Int)) {
            Std.string(cast(value, Int));
        } else if (Std.isOfType(value, String)) {
            cast(value, String);
        } else if (Std.isOfType(value, Bool)) {
            Std.string(cast(value, Bool));
        } else {
            Std.string(value);
        };
    }

    static function main() {
        trace(describeAny(42));
        trace(describeAny("ok"));
        trace(describeAny(true));
    }
}
