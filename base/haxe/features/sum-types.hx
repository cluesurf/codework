enum Shape {
    Circle(radius:Float);
    Rectangle(width:Float, height:Float);
}

class Main {
    static function area(shape:Shape):Float {
        return switch (shape) {
            case Circle(radius): Math.PI * radius * radius;
            case Rectangle(width, height): width * height;
        };
    }

    static function main() {
        trace(area(Circle(2.0)));
        trace(area(Rectangle(3.0, 4.0)));
    }
}
