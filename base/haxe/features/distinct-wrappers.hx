abstract Celsius(Float) {
    public inline function new(value:Float) {
        this = value;
    }

    public inline function value():Float {
        return this;
    }
}

abstract Fahrenheit(Float) {
    public inline function new(value:Float) {
        this = value;
    }
}

class Main {
    static function isBoiling(temp:Celsius):Bool {
        return temp.value() >= 100.0;
    }

    static function main() {
        trace(isBoiling(new Celsius(100.0)));
        // isBoiling(new Fahrenheit(100.0)); // Compile-time error: Fahrenheit should be Celsius
    }
}
