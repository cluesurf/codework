fun circleArea(radius: Double): Double = 3.141592653589793 * radius * radius

fun main() {
    val area = circleArea(2.5)
    val infinity = 1.0 / 0.0
    val notANumber = 0.0 / 0.0
    println(area)
    println(infinity)
    println(notANumber.isNaN())
    println(notANumber == notANumber)
}
