abstract Meters(Float) {
    public inline function new(value:Float) {
        this = value;
    }

    @:op(A + B)
    public static function add(left:Meters, right:Meters):Meters;

    @:op(A < B)
    public static function lessThan(left:Meters, right:Meters):Bool;

    public inline function toFloat():Float {
        return this;
    }
}

class Main {
    static function main() {
        final total = new Meters(3.5) + new Meters(1.5);
        trace(total.toFloat());
        trace(new Meters(2.0) < new Meters(5.0));
    }
}
