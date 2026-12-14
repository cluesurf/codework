fun classifyScore(score: Int): String = when (score) {
    100 -> "perfect"
    in 80..99 -> "strong"
    in 60..79 -> "passing"
    else -> "retry"
}

println(classifyScore(100))
println(classifyScore(88))
println(classifyScore(65))
println(classifyScore(42))
