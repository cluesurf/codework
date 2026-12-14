class Vec2Ops extends Object;

struct Vec2 {
    var float X;
    var float Y;
};

static final operator(16) Vec2 +(Vec2 A, Vec2 B) {
    local Vec2 Sum;
    Sum.X = A.X + B.X;
    Sum.Y = A.Y + B.Y;
    return Sum;
}

function Vec2 AddPair() {
    local Vec2 A, B;
    A.X = 1.0; A.Y = 2.0;
    B.X = 3.0; B.Y = 4.0;
    return A + B;
}
