fun classifyScore(score: Int): String = when (score) {
    100 -> "perfect"
    in 80..99 -> "strong"
    in 60..79 -> "passing"
    else -> "retry"
}

fun main() {
    for (score in listOf(100, 88, 65, 42)) {
        println("$score -> ${classifyScore(score)}")
    }
}
