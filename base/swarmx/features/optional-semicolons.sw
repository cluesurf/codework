module pairs

pub def sumPair(a: int, b: int) -> int {
    let left = a + 1
    let right = b + 1
    return left + right
}

test "newlines terminate statements without semicolons" {
    assert sumPair(3, 4) == 9
}
