fun sumAll(vararg values: Int): Int = values.sum()

fun main() {
    println(sumAll(1, 2, 3, 4))
    println(sumAll())
}
