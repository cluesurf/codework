typeside Ty = literal { imports sql }

schema Heap = literal : Ty {
  entities Node
  foreign_keys next : Node -> Node
  attributes reachable : Node -> Boolean
}

instance Graph = literal : Heap {
  generators head middle tail orphanA orphanB : Node
  equations
    head.next = middle middle.next = tail tail.next = tail
    head.reachable = true middle.reachable = true tail.reachable = true
    orphanA.next = orphanB orphanB.next = orphanA
    orphanA.reachable = false orphanB.reachable = false
}

query Live = literal : Heap -> Heap {
  entity Node -> { from n:Node where n.reachable = true foreign_keys next -> { n -> n.next } attributes reachable -> n.reachable }
}

instance Collected = eval Live Graph
