fun String.words(): List<String> =
    trim().split(Regex("\\s+")).filter { it.isNotEmpty() }

val tokens = "alpha beta gamma".words()
println("${tokens.size}: $tokens")
