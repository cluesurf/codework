type ChainNode {
  label : String,
  nextNode : Maybe(ChainNode)
}

module HeapDemo {
  fun createOrphanCycle : String {
    let orphanA = { label: "a", nextNode: Maybe.Nothing }
    let orphanB = { label: "b", nextNode: Maybe.Just(orphanA) }
    orphanB.label
  }

  fun buildReachable : ChainNode {
    let ignored = createOrphanCycle()
    let tail = { label: "tail", nextNode: Maybe.Nothing }
    let middle = { label: "middle", nextNode: Maybe.Just(tail) }
    { label: "head", nextNode: Maybe.Just(middle) }
  }
}
