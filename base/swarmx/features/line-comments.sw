module arithmetic

// Multiplies the input integer by two.
pub def doubleValue(n: int) -> int {
    return n * 2 // Multiply n by 2 and return the result.
}

test "doubleValue ignores line comments" {
    assert doubleValue(6) == 12
}
