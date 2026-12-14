module pure_math

// Functions without `uses [...]` are strictly pure in SwarmX.
// Calling io.print or mutating external state here is rejected at compile time.
pub def squareSum(a: int, b: int) -> int {
    return a * a + b * b
}

test "pure function is referentially transparent" {
    assert squareSum(3, 4) == 25
}
