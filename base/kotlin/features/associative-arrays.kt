fun lookupUpdatedScore(name: String): Int? {
    val scores = mutableMapOf(
        "ada" to 95,
        "lin" to 88,
        "sam" to 91,
    )
    scores["lin"] = 92
    return scores[name]
}

fun main() {
    println(lookupUpdatedScore("lin"))
    println(lookupUpdatedScore("ada"))
}
