const head = { value: 'head', next: { value: 'middle', next: { value: 'tail' } } }

function makeOrphanCycle() {
  const orphanA = { value: 'a' }
  const orphanB = { value: 'b', next: orphanA }
  orphanA.next = orphanB
  return new WeakRef(orphanA)
}

const orphanRef = makeOrphanCycle()
console.log(head.next.next.value, orphanRef.deref() !== undefined)
