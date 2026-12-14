class Main {
    static function classifyScore(score:Int):String {
        return switch (score) {
            case 100: "perfect";
            case value if (value >= 80 && value <= 99): "strong";
            case value if (value >= 60 && value <= 79): "passing";
            case _: "retry";
        };
    }

    static function main() {
        trace(classifyScore(100));
        trace(classifyScore(88));
        trace(classifyScore(65));
        trace(classifyScore(42));
    }
}
