data class Node(val label: String, val children: List<Int>)

fun main() {
    val first = Node("a", listOf(1, 2))
    val second = Node("a", listOf(1, 2))
    val different = Node("a", listOf(1, 3))
    println(first == second)
    println(first == different)
}
