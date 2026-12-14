#Requires AutoHotkey v2.0

UpdateScore() {
    score := 10
    score := score + 15
    score := 40
    return score
}

finalScore := UpdateScore() ; 40
