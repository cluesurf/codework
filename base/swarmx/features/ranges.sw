module progression

pub def sumEvenRange() -> int {
    let mut total = 0
    for n in 2..=10 step 2 {
        total += n
    }
    return total
}

test "stepped range sums 2, 4, 6, 8, 10" {
    assert sumEvenRange() == 30
}
