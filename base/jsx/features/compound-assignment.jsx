export function bumpSlot(counts, getIndex) {
  counts[getIndex()] += 5
  return counts
}

export function runBumpExample() {
  const counts = [10, 20]
  let callCounter = 0
  bumpSlot(counts, () => {
    callCounter += 1
    return 1
  })
  return { counts, callCounter }
}
