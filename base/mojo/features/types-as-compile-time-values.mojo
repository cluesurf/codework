@fieldwise_init
struct Pair[T: Copyable & Movable](Copyable, Movable):
    var first: T
    var second: T


comptime PairOf[T: Copyable & Movable] = Pair[T]


fn main():
    var int_pair = PairOf[Int32](4, 9)
    var bool_pair = PairOf[Bool](True, False)
    print(int_pair.first + int_pair.second)
    print(bool_pair.first)
