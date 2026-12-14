type Node = { label : Text, next : Option(Node) }

make-orphan-cycle() = {
  let rec orphanA = { label = "orphanA", next = Some(orphanB) }
  let rec orphanB = { label = "orphanB", next = Some(orphanA) }
  orphanA.label
}

build-graph() = {
  let _ = make-orphan-cycle()
  let tail = { label = "tail", next = None }
  let middle = { label = "middle", next = Some(tail) }
  let head = { label = "head", next = Some(middle) }
  -- Tracing GC keeps head -> middle -> tail live and reclaims orphanA <-> orphanB
  head
}
