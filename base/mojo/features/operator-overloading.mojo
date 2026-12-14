@fieldwise_init
struct Vec2(Copyable, Movable):
    var x: Int
    var y: Int

    fn __add__(self, other: Vec2) -> Vec2:
        return Vec2(self.x + other.x, self.y + other.y)


fn main():
    var total = Vec2(1, 2) + Vec2(3, 4)
    print(total.x, total.y)
