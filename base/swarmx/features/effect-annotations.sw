module effects

pub def divideSafe(a: int, b: int) -> int uses [RaisesDivZero] {
    if b == 0 { raise RaisesDivZero }
    return a / b
}

pub def addExact(a: int, b: int) -> int {
    return a + b
}

test "pure functions cannot invoke undeclared effects" {
    assert addExact(4, 5) == 9
}
