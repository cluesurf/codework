export function bumpSlot(counts: number[], getIndex: () => number): void {
  counts[getIndex()] += 5
}

const counts = [10, 20]
let callCounter = 0
const pickIndex = (): number => {
  callCounter += 1
  return 1
}

bumpSlot(counts, pickIndex)
console.log(counts, callCounter)
