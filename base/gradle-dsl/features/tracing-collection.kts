import java.lang.ref.WeakReference

class Node(val value: String, var next: Node? = null)

fun createOrphanCycle(): Pair<WeakReference<Node>, WeakReference<Node>> {
    val orphanA = Node("orphanA")
    val orphanB = Node("orphanB", orphanA)
    orphanA.next = orphanB
    return WeakReference(orphanA) to WeakReference(orphanB)
}

val head = Node("head", Node("middle", Node("tail")))
val (weakA, weakB) = createOrphanCycle()
System.gc()

println("tail=${head.next?.next?.value}")
println("reclaimedA=${weakA.get() == null}, reclaimedB=${weakB.get() == null}")
