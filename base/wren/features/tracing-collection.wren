class Node {
  construct new(name) {
    _name = name
    _next = null
  }
  name { _name }
  next=(node) { _next = node }
  next { _next }
}

var head = Node.new("head")
head.next = Node.new("middle")
head.next.next = Node.new("tail")
{
  var orphanA = Node.new("orphanA")
  var orphanB = Node.new("orphanB")
  orphanA.next = orphanB
  orphanB.next = orphanA
}
System.gc()
System.print("%(head.name) -> %(head.next.name) -> %(head.next.next.name)")
