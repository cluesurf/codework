fun readAt(numbers: IntArray, index: Int): Int = numbers[index]

val numbers = intArrayOf(10, 20, 30)
println(readAt(numbers, 2))

try {
    readAt(numbers, 5)
} catch (error: ArrayIndexOutOfBoundsException) {
    println("bounds error: ${error.message}")
}
