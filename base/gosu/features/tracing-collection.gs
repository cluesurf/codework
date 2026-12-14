uses java.lang.ref.WeakReference

class Node {
  var _value : String as readonly Value
  var _next : Node as Next

  construct(value : String, next : Node = null) {
    _value = value
    _next = next
  }
}

function makeOrphanCycle() : WeakReference<Node> {
  var orphanA = new Node("a")
  var orphanB = new Node("b", orphanA)
  orphanA.Next = orphanB
  return new WeakReference<Node>(orphanA)
}

var head = new Node("head", new Node("middle", new Node("tail")))
var weakOrphan = makeOrphanCycle()
System.gc()
print("tail=${head.Next.Next.Value} orphanAlive=${weakOrphan.get() != null}")
