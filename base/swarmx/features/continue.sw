module filter

pub def sumPositives() -> int {
    let items = [3, -1, 4, -2, 5]
    let mut sum = 0
    for item in items {
        if item < 0 {
            continue
        }
        sum += item
    }
    return sum
}

test "continue skips negative values" {
    assert sumPositives() == 12
}
