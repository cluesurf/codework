module score

pub def finalScore() -> int {
    let mut score = 10
    score = score + 15
    score = 40
    return score
}

test "mutable variable updates across assignments" {
    assert finalScore() == 40
}
