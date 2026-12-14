const val MAX_RETRIES = 3

fun totalAttempts(extra: Int): Int = MAX_RETRIES + extra

fun main() {
    println(totalAttempts(2))
}
