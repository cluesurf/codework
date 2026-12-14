export const head = {
  value: 'head',
  next: {
    value: 'middle',
    next: { value: 'tail', next: null },
  },
}

function makeOrphanCycle() {
  const orphanA = { value: 'a', next: null }
  const orphanB = { value: 'b', next: orphanA }
  orphanA.next = orphanB
  return [new WeakRef(orphanA), new WeakRef(orphanB)]
}

export const orphanRefs = makeOrphanCycle()
export const tailValue = head.next.next.value
