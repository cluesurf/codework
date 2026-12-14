using [java] java.lang::System
using [java] java.lang.ref::WeakReference

class Node {
  const Str value
  Node? next
  new make(Str value) { this.value = value }
}

class TracingCollection {
  static WeakReference[] buildOrphanCycle() {
    orphanA := Node("a")
    orphanB := Node("b")
    orphanA.next = orphanB
    orphanB.next = orphanA
    return [WeakReference(orphanA), WeakReference(orphanB)]
  }

  static Void main() {
    head := Node("head")
    head.next = Node("middle")
    head.next.next = Node("tail")
    orphans := buildOrphanCycle()

    System.gc()
    cleared := orphans[0].get() == null && orphans[1].get() == null
    echo("${head.next.next.value} orphanCleared=$cleared")
  }
}
