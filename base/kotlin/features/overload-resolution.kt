fun describe(value: Int): String = "int: $value"
fun describe(value: String): String = "text: $value"
fun describe(first: Int, second: Int): String = "pair: ${first + second}"

fun main() {
    println(describe(42))
    println(describe("hi"))
    println(describe(3, 4))
}
