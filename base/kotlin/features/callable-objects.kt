class LinearScale(val factor: Int, val offset: Int) {
    operator fun invoke(input: Int): Int = factor * input + offset
}

fun main() {
    val scale = LinearScale(3, 2)
    println(scale(5))
    println(scale(0))
}
