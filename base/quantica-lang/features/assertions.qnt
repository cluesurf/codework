fn positive_ratio(numerator: int, denominator: int) -> int {
    assert(denominator > 0, "denominator must be positive");
    return numerator / denominator;
}

fn main() {
    print(positive_ratio(10, 2));
    // positive_ratio(10, 0) aborts with an assertion failure.
}
