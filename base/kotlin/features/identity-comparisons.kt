data class Node(val value: Int)

fun isSameIdentity(left: Node, right: Node): Boolean = left === right

fun main() {
    val first = Node(1)
    val second = Node(1)
    val same = first
    println("equal=${first == second}, sameRef=${isSameIdentity(first, same)}")
    println("distinctRef=${isSameIdentity(first, second)}")
}
