module blocks

pub def scopedTotals() -> (int, int) {
    let total = 10
    let mut innerTotal = 0
    {
        let total = 25
        innerTotal = total
    }
    return (innerTotal, total)
}

test "block scope confines shadowed binding" {
    assert scopedTotals() == (25, 10)
}
