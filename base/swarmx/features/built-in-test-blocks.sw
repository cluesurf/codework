module adder

pub def add(a: int, b: int) -> int {
    return a + b
}

test "add computes sum" {
    assert add(2, 3) == 5
}
