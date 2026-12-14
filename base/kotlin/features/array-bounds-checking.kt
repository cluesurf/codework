fun readAt(nums: IntArray, index: Int): Int = nums[index]

fun main() {
    val nums = intArrayOf(10, 20, 30)
    println(readAt(nums, 2))
    try {
        println(readAt(nums, 5))
    } catch (error: ArrayIndexOutOfBoundsException) {
        println("Bounds error: ${error.message}")
    }
}
