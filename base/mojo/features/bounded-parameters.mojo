@fieldwise_init
struct Token(Copyable, Movable):
    var id: Int


fn largest[T: Comparable & Copyable & Movable](first: T, second: T) -> T:
    if second < first:
        return first
    return second


fn main():
    print(largest(7, 12))
    print(largest(String("apple"), String("pear")))
    # largest(Token(1), Token(2)) fails at compile time: Token does not satisfy Comparable.
