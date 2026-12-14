Add(a: int, b: int): int {
    return a + b
}

test "add two integers" {
    Assert(Add(2, 3) == 5)
}
