struct Vec2:
    public final X as int
    public final Y as int

    def constructor(x as int, y as int):
        X = x
        Y = y

    static def op_Addition(left as Vec2, right as Vec2) as Vec2:
        return Vec2(left.X + right.X, left.Y + right.Y)

    override def ToString() as string:
        return "Vec2($(X), $(Y))"

result = Vec2(1, 2) + Vec2(3, 4)
print(result)  # Vec2(4, 6)
