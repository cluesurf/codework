@fieldwise_init
struct Point(Copyable, Movable):
    var x: Int
    var y: Int

    fn as_tuple(self) -> Tuple[Int, Int]:
        return (self.x, self.y)


fn main():
    var x, y = Point(3, 4).as_tuple()
    var name, score = ("Ada", 42)
    print(x, y, name, score)
