fun findNegative(nums: List<Int>): Int {
    nums.forEach { value ->
        if (value < 0) return value
    }
    return 0
}

fun main() {
    println(findNegative(listOf(4, -3, 9)))
    println(findNegative(listOf(4, 2, 9)))
}
