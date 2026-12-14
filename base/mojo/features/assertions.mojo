fn positive_ratio(numerator: Int, denominator: Int) -> Int:
    debug_assert[assert_mode="safe"](
        denominator > 0,
        "denominator must be positive",
    )
    return numerator // denominator


fn main():
    print(positive_ratio(10, 2))
