import kotlin.concurrent.thread

fun threadedSum(left: List<Int>, right: List<Int>): Int {
    val partials = IntArray(2)
    val first = thread { partials[0] = left.sum() }
    val second = thread { partials[1] = right.sum() }
    first.join()
    second.join()
    return partials[0] + partials[1]
}

fun main() {
    println(threadedSum(listOf(1, 2, 3), listOf(4, 5, 6)))
}
