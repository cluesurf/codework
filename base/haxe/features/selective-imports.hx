import Main.Stats.min;
import Main.Stats.max;

class Stats {
    public static function min(left:Int, right:Int):Int {
        return left < right ? left : right;
    }

    public static function max(left:Int, right:Int):Int {
        return left > right ? left : right;
    }

    public static function abs(value:Int):Int {
        return value < 0 ? -value : value;
    }
}

class Main {
    static function main() {
        trace(min(3, 7));
        trace(max(3, 7));
        // trace(abs(-3)); // Compile-time error: Unknown identifier abs
    }
}
