fn second_value[
    First: Copyable & Movable,
    Second: Copyable & Movable,
](pair: Tuple[First, Second]) -> Second:
    var _, second = pair
    return second


fn main():
    print(second_value((10, 42)))
    print(second_value(("skip", "keep")))
