fun sumEvenRange(start: Int, end: Int, stepSize: Int): Int =
    (start..end step stepSize).sum()

fun main() {
    println(sumEvenRange(2, 10, 2))
}
