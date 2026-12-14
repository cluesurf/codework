import kotlin.math.sqrt

fun hypotenuse(width: Double, height: Double): Double {
    fun square(value: Double): Double = value * value
    return sqrt(square(width) + square(height))
}

fun main() {
    println(hypotenuse(3.0, 4.0))
    println(hypotenuse(5.0, 12.0))
}
