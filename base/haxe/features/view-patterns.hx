class Main {
    static function lookupCount(key:String, counts:Map<String, Int>):Int {
        return switch (counts) {
            case _.get(key) => count if (count != null): count;
            case _: 0;
        };
    }

    static function main() {
        final counts = ["a" => 5];
        trace(lookupCount("a", counts));
        trace(lookupCount("z", counts));
    }
}
