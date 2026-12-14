@fieldwise_init
struct Point(Copyable, Movable, Equatable, Writable):
    var x: Int
    var y: Int

    fn __eq__(self, other: Self) -> Bool:
        return self.x == other.x and self.y == other.y

    fn with_y(self, y: Int) -> Self:
        return Self(self.x, y)

    fn write_to(self, mut writer: Some[Writer]):
        writer.write("Point(", self.x, ", ", self.y, ")")


fn main():
    var origin_point = Point(3, 4)
    print(origin_point == Point(3, 4))
    print(origin_point.with_y(9))
