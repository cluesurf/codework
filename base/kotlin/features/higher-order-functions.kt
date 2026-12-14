fun applyTwice(fn: (Int) -> Int, value: Int): Int = fn(fn(value))

fun main() {
    val result = applyTwice({ x -> x + 3 }, 4)
    println(result)
}
