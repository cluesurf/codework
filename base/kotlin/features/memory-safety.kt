fun sumSlice(slice: List<Int>): Int = slice.sum()

fun main() {
    val values = mutableListOf(2, 4, 6)
    val total = sumSlice(values.toList())
    values.add(8)
    println("sum=$total len=${values.size}")
}
