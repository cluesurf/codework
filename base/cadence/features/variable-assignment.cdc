access(all) fun main(): Int {
    var score: Int = 10
    score = score + 15
    assert(score == 25, message: "expected intermediate score 25")
    score = 40
    return score
}
