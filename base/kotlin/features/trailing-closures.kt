fun repeatTimes(count: Int, action: (Int) -> Int): List<Int> =
    List(count, action)

fun main() {
    println(repeatTimes(3) { index -> index * 2 })
    println(repeatTimes(0) { index -> index })
}
