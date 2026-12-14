class Vec2
    x = 0
    y = 0
    func init(a, b)
        x = a
        y = b
    func operator(op, other)
        if op = "+"
            return new Vec2(x + other.x, y + other.y)
        ok

v = new Vec2(1, 2) + new Vec2(3, 4)
see "(" + v.x + ", " + v.y + ")" + nl
