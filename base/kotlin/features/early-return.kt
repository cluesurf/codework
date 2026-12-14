fun firstEven(nums: List<Int>): Int {
    for (value in nums) {
        if (value % 2 == 0) {
            return value
        }
    }
    return -1
}

fun main() {
    println(firstEven(listOf(1, 3, 8, 10)))
    println(firstEven(listOf(1, 3, 5)))
}
