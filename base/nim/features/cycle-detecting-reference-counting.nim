# Compile with: nim c --mm:orc cycle_detecting_reference_counting.nim
var reclaimedCount = 0

type
  NodeObj = object
    id: int
    next: ref NodeObj
  Node = ref NodeObj

proc `=destroy`(node: NodeObj) =
  if node.id != 0:
    inc reclaimedCount
  `=destroy`(node.next)

proc createCycle() =
  let a = Node(id: 1)
  let b = Node(id: 2)
  a.next = b
  b.next = a

createCycle()
GC_fullCollect()
echo reclaimedCount
