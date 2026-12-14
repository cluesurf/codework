@:nullSafety(Strict)
class Main {
    static function findCity(code:String):Null<String> {
        return code == "BKY" ? "Berkeley" : null;
    }

    static function cityOrUnknown(code:String):String {
        final city = findCity(code);
        return city != null ? city : "unknown";
    }

    static function main() {
        trace(cityOrUnknown("BKY"));
        trace(cityOrUnknown("ZZZ"));
    }
}
