class Vec2 {
    x = 0;
    y = 0;
    constructor(x, y) {
        this.x = x;
        this.y = y;
    }
    function _add(other) {
        return Vec2(x + other.x, y + other.y);
    }
}

local sum = Vec2(1, 2) + Vec2(3, 4);
print(sum.x + ", " + sum.y + "\n");
