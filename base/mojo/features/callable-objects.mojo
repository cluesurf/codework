@fieldwise_init
struct LinearScale(Copyable, Movable):
    var factor: Int
    var offset: Int

    fn __call__(self, value: Int) -> Int:
        return self.factor * value + self.offset


fn main():
    var scale = LinearScale(3, 2)
    print(scale(5))
    print(scale(0))
