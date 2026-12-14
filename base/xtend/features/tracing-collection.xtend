import java.lang.ref.WeakReference

class Node {
    public val String value
    public var Node next

    new(String value, Node next) {
        this.value = value
        this.next = next
    }
}

class TracingCollection {
    def static WeakReference<Node> makeOrphanCycle() {
        val orphanA = new Node("orphanA", null)
        val orphanB = new Node("orphanB", orphanA)
        orphanA.next = orphanB
        new WeakReference<Node>(orphanA)
    }

    def static void main(String[] args) {
        val head = new Node("head", new Node("middle", new Node("tail", null)))
        val weakOrphan = makeOrphanCycle()
        System.gc()
        println(head.next.next.value)  // tail
        println(weakOrphan.get === null)
    }
}
