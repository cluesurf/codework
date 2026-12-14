class Main {
    static function comparePair(x:Int, y:Int):String {
        return switch ([x, y]) {
            case [left, right] if (left == right): "equal";
            case [left, right] if (left > right): "greater";
            case _: "less";
        };
    }

    static function main() {
        trace(comparePair(3, 3));
        trace(comparePair(5, 2));
        trace(comparePair(1, 4));
    }
}
