import std.ref.{CleanupPolicy, WeakRef}
import std.runtime.gc

class Node {
    public Node(public let value: String, public var next!: ?Node = None) {}
}

func makeOrphanCycle(): WeakRef<Node> {
    let orphanA = Node("a")
    let orphanB = Node("b")
    orphanA.next = Some(orphanB)
    orphanB.next = Some(orphanA)
    return WeakRef<Node>(orphanA, CleanupPolicy.EAGER)
}

main() {
    let head = Node("head", next: Some(Node("middle", next: Some(Node("tail")))))
    let weakOrphan = makeOrphanCycle()
    gc(heavy: true)
    let tailValue = match (head.next) {
        case Some(mid) => mid.next?.value ?? "missing"
        case None => "missing"
    }
    println("tail=${tailValue}, orphanCleared=${weakOrphan.value.isNone()}")
}
