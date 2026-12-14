module words

pub def totalLength() -> int {
    let words = ["ant", "bear", "cat"]
    let mut total = 0
    for word in words {
        total += word.length
    }
    return total
}

test "for-in sums word lengths" {
    assert totalLength() == 10
}
