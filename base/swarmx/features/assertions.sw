module ratios

pub def positiveRatio(numerator: int, denominator: int) -> int {
    assert denominator > 0
    return numerator / denominator
}

test "assert guards positive denominator" {
    assert positiveRatio(20, 4) == 5
}
