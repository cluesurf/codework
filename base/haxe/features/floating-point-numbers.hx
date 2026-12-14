class Main {
    static function circleArea(radius:Float):Float {
        return 3.141592653589793 * radius * radius;
    }

    static function main() {
        final inf = 1.0 / 0.0;
        final nan = 0.0 / 0.0;
        trace(circleArea(2.5));
        trace(inf);
        trace(Math.isNaN(nan));
        trace(nan != nan);
    }
}
