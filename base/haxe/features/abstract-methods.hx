abstract class Shape {
    public abstract function area():Float;

    public function summary():String {
        return 'area=${area()}';
    }
}

class Rectangle extends Shape {
    final width:Float;
    final height:Float;

    public function new(width:Float, height:Float) {
        this.width = width;
        this.height = height;
    }

    public override function area():Float {
        return width * height;
    }
}

class Main {
    static function main() {
        final rect:Shape = new Rectangle(4.0, 5.0);
        trace(rect.summary());
        // new Shape(); // Compile-time error: Cannot instantiate abstract class
    }
}
