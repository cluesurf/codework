typedef Point2D = {
    x:Float,
    y:Float,
};

class Main {
    static function manhattan(point:Point2D):Float {
        return Math.abs(point.x) + Math.abs(point.y);
    }

    static function main() {
        final coords = {x: 3.0, y: 4.0};
        trace(manhattan(coords));
    }
}
