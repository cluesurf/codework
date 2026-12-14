module pricing

pub def lineTotal(unitPrice: int, quantity: int) -> int {
    return unitPrice * quantity
}

test "lineTotal enforces integer types" {
    assert lineTotal(15, 3) == 45
    // lineTotal("15", 3) // compile-time type error
}
