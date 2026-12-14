fun main() {
    val items = listOf(1, 2, 3)
    val doubled = items.map { it * 2 }
    val total = doubled.sum()
    println(total)
}
