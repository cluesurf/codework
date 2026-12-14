def second_value[A, B](pair: tuple[A, B]) -> B:
    _, second = pair
    return second


print(second_value((10, 42)))
print(second_value(("skip", "keep")))
