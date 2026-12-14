class Vec2 {
    int x;
    int y;

    Vec2(int x = 0, int y = 0) {
        this.x = x;
        this.y = y;
    }

    Vec2 opAdd(const Vec2 &in other) const {
        return Vec2(x + other.x, y + other.y);
    }
}

void main() {
    Vec2 sum = Vec2(1, 2) + Vec2(3, 4);
    print("(" + sum.x + ", " + sum.y + ")\n");
}
