access(all) fun positiveRatio(_ numerator: Int, _ denominator: Int): Int {
    assert(denominator > 0, message: "denominator must be positive")
    return numerator / denominator
}

access(all) fun main(): Int {
    // Calling positiveRatio(10, 0) aborts execution with an assertion failure.
    return positiveRatio(10, 2)
}
