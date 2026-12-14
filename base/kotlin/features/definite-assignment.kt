fun classifyScore(score: Int): String {
    val status: String
    if (score >= 50) {
        status = "high"
    } else {
        status = "low"
    }
    return status
}

fun main() {
    println(classifyScore(72))
    println(classifyScore(30))
}
