import std.stdio : writeln;

struct Vec2 {
    int x;
    int y;

    Vec2 opBinary(string op : "+")(Vec2 other) const {
        return Vec2(x + other.x, y + other.y);
    }
}

void main() {
    auto sum = Vec2(1, 2) + Vec2(3, 4);
    writeln(sum.x, " ", sum.y);
}
