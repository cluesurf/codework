public struct Vec2(x: Long, y: Long) {
    public def this(x: Long, y: Long) {
        property(x, y);
    }

    public operator this + (other: Vec2): Vec2 {
        return Vec2(this.x + other.x, this.y + other.y);
    }

    public def toString(): String {
        return "Vec2(" + x + ", " + y + ")";
    }

    public static def main(args: Rail[String]) {
        val sum = Vec2(1, 2) + Vec2(3, 4);
        Console.OUT.println(sum);
    }
}
