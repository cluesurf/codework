module math

pub def sumDoubled() -> int {
    let items = [1, 2, 3]
    let mut total = 0
    for item in items {
        total += item * 2
    }
    return total
}

test "infers list and accumulator types" {
    assert sumDoubled() == 12
}
