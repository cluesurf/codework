enum Shape {
    Circle(radius:Float);
    Rect(width:Float, height:Float);
}

class Main {
    static function area(shape:Shape):Float {
        return switch (shape) {
            case Circle(radius): Math.PI * radius * radius;
            case Rect(width, height): width * height;
        };
    }

    static function main() {
        trace(area(Circle(2.0)));
        trace(area(Rect(3.0, 4.0)));
    }
}
