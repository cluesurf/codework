from std.collections import InlineArray


struct FixedVec[T: Copyable & Movable, N: Int](Copyable, Movable):
    var data: InlineArray[T, N]

    fn __init__(out self, var data: InlineArray[T, N]):
        self.data = data^

    fn __len__(self) -> Int:
        return Self.N

    fn head(self) -> T:
        constrained[Self.N > 0, "FixedVec must have length > 0"]()
        return self.data[0]


fn main():
    var vec = FixedVec[Int, 3](InlineArray[Int, 3](1, 2, 3))
    print(len(vec), vec.head())
