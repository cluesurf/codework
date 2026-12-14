val scores = mutableMapOf(
    "ada" to 95,
    "lin" to 88,
    "sam" to 91,
)
scores["lin"] = 92

fun lookupUpdatedScore(name: String): Int? = scores[name]

println(lookupUpdatedScore("lin"))
println(lookupUpdatedScore("ada"))
