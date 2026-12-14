module loops

pub def halvings(mut n: int) -> int {
    let mut steps = 0
    while n > 1 {
        n = n / 2
        steps += 1
    }
    return steps
}

test "while loop skips body when false initially" {
    assert halvings(1) == 0
    assert halvings(8) == 3
}
