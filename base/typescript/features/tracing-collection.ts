interface Node {
  value: string
  next?: Node
}

const head: Node = { value: 'head', next: { value: 'middle', next: { value: 'tail' } } }

function makeOrphanCycle(): WeakRef<Node> {
  const orphanA: Node = { value: 'a' }
  const orphanB: Node = { value: 'b', next: orphanA }
  orphanA.next = orphanB
  return new WeakRef(orphanA)
}

const orphanRef = makeOrphanCycle()
console.log(head.next?.next?.value, orphanRef.deref() !== undefined)
