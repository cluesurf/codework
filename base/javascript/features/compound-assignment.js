function bumpSlot(counts, getIndex) {
  counts[getIndex()] += 5
  return counts
}

let callCounter = 0
const counts = [10, 20]
const getIndex = () => {
  callCounter += 1
  return 1
}

bumpSlot(counts, getIndex)
console.log(counts, callCounter)
