abstract Vec2({x:Float, y:Float}) {
    public inline function new(x:Float, y:Float) {
        this = {x: x, y: y};
    }

    public var x(get, never):Float;
    inline function get_x():Float return this.x;

    public var y(get, never):Float;
    inline function get_y():Float return this.y;

    @:op(A + B)
    public function add(other:Vec2):Vec2 {
        return new Vec2(this.x + other.x, this.y + other.y);
    }
}

class Main {
    static function main() {
        final sum = new Vec2(1, 2) + new Vec2(3, 4);
        trace('Vec2(${sum.x}, ${sum.y})');
    }
}
