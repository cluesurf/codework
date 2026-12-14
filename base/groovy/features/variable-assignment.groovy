int updateScore() {
    int score = 10
    score = score + 15
    assert score == 25
    score = 40
    return score
}

assert updateScore() == 40
println updateScore()
