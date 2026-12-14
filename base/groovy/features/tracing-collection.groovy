import java.lang.ref.WeakReference

class Node {
    final String value
    Node next

    Node(String value, Node next = null) {
        this.value = value
        this.next = next
    }
}

WeakReference<Node> makeOrphanCycle() {
    def orphanA = new Node('a')
    def orphanB = new Node('b', orphanA)
    orphanA.next = orphanB
    return new WeakReference<>(orphanA)
}

def head = new Node('head', new Node('middle', new Node('tail')))
def weakOrphan = makeOrphanCycle()
System.gc()
assert head.next.next.value == 'tail'
println "tail=${head.next.next.value} orphanCleared=${weakOrphan.get() == null}"
