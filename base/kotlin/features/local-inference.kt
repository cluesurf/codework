fun summarize(): Int {
    val count = 42
    val scores = listOf(1.5, 2.5)
    return count + scores.size
}

fun main() {
    println(summarize())
}
