fun grade(score: Int): String = when (score) {
    in 90..100 -> "A"
    in 80..89 -> "B"
    in 0..79 -> "C"
    else -> "invalid"
}

fun main() {
    println(grade(95))
    println(grade(80))
    println(grade(65))
}
