fun sumThree(vararg values: Int): Int {
    require(values.size == 3) { "Expected exactly three values" }
    val (first, second, third) = values
    return first + second + third
}

fun main() {
    val numbers = intArrayOf(4, 5, 6)
    println(sumThree(*numbers))
    println(sumThree(*intArrayOf(10, -3, 2)))
}
