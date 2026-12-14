class Main {
    static function classify(temperature:Int):String {
        final tier = if (temperature >= 30) {
            "hot";
        } else if (temperature >= 15) {
            "mild";
        } else {
            "cold";
        };
        return tier;
    }

    static function main() {
        trace(classify(32));
        trace(classify(20));
        trace(classify(5));
    }
}
