class Main {
    static function clamp(value:Int, low:Int, high:Int):Int {
        if (value < low) {
            return low;
        }
        if (value > high) {
            return high;
        }
        return value;
    }

    static function main() {
        trace(clamp(15, 0, 10));
        trace(clamp(-3, 0, 10));
        trace(clamp(7, 0, 10));
    }
}
