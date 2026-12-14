fn update-score {
    var score = 10
    set score = (+ $score 15)
    set score = 40
    put $score
}

put (update-score)
