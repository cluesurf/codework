class Vec2(shared Integer x, shared Integer y)
        satisfies Summable<Vec2> {
    shared actual Vec2 plus(Vec2 other)
            => Vec2(x + other.x, y + other.y);
    shared actual String string => "Vec2(``x``, ``y``)";
}

shared void run() {
    Vec2 total = Vec2(1, 2) + Vec2(3, 4);
    print(total);
}
