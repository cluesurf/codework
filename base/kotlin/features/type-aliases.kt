import kotlin.math.abs

typealias Point2D = Pair<Double, Double>

fun manhattan(point: Point2D): Double = abs(point.first) + abs(point.second)

fun main() {
    val rawPair: Pair<Double, Double> = 3.0 to 4.0
    println(manhattan(rawPair))
}
