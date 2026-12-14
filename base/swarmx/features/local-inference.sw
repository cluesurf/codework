module summary

pub def summarize() -> int {
    let count = 42
    let scores = [1.5, 2.5]
    return count + scores.length
}

test "local inference deduces concrete types" {
    assert summarize() == 44
}
