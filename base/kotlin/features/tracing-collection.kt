import java.lang.ref.WeakReference

class Node(val value: String, var next: Node? = null)

fun makeOrphanCycle(): WeakReference<Node> {
    val orphanA = Node("a")
    val orphanB = Node("b", orphanA)
    orphanA.next = orphanB
    return WeakReference(orphanA)
}

fun main() {
    val head = Node("head", Node("middle", Node("tail")))
    val weakOrphan = makeOrphanCycle()
    System.gc()
    println("tail=${head.next?.next?.value} orphanAlive=${weakOrphan.get() != null}")
}
