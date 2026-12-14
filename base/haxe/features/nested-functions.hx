class Main {
    static function hypotenuse(width:Float, height:Float):Float {
        function square(value:Float):Float {
            return value * value;
        }
        return Math.sqrt(square(width) + square(height));
    }

    static function main() {
        trace(hypotenuse(3.0, 4.0));
        trace(hypotenuse(5.0, 12.0));
    }
}
