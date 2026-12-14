defineReplace(computeScore) {
    score = 10
    score = $$num_add($$score, 15)
    score = 40
    return($$score)
}

finalScore = $$computeScore()
message($$finalScore)
