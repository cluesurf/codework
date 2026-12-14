func positiveRatio(_ numerator: Int, _ denominator: Int) -> Int {
    assert(denominator > 0, "denominator must be positive")
    return numerator / denominator
}

print(positiveRatio(10, 2))
// positiveRatio(10, 0) aborts with an assertion failure.
