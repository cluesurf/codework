fun oddSquareSum(numbers: List<Int>): Int =
    numbers
        .asSequence()
        .filter { it % 2 != 0 }
        .map { it * it }
        .sum()

fun main() {
    println(oddSquareSum(listOf(1, 2, 3, 4, 5)))
}
