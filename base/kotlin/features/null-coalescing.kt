fun resolveTimeout(configured: Int?): Int = configured ?: 30

fun main() {
    println(resolveTimeout(null))
    println(resolveTimeout(0))
    println(resolveTimeout(10))
}
