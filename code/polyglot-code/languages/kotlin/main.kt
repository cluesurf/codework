fun fact(n: Int): Long = if (n <= 1) 1L else n * fact(n - 1)

fun main() {
    println("Hello, World! - Rayyan Anwar")
    var a = 0L
    var b = 1L
    val out = mutableListOf<Long>()
    repeat(10) {
        out.add(a)
        val t = a + b; a = b; b = t
    }
    println("Fibonacci(10): " + out.joinToString(" "))
    println("Factorial(5): ${fact(5)}")
}
