class Main {
    static function lookupUpdatedScore(name:String):Null<Int> {
        final scores = ["ada" => 95, "lin" => 88, "sam" => 91];
        scores["lin"] = 92;
        return scores[name];
    }

    static function main() {
        trace(lookupUpdatedScore("lin"));
        trace(lookupUpdatedScore("ada"));
    }
}
