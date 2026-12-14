#import "Basic";

Vec2 :: struct {
    x: float32;
    y: float32;
}

operator + :: (left: Vec2, right: Vec2) -> Vec2 {
    return .{ x = left.x + right.x, y = left.y + right.y };
}

main :: () {
    sum := Vec2.{ 1, 2 } + Vec2.{ 3, 4 };
    print("Vec2(%, %)\n", sum.x, sum.y);
}
