function bumpSlot(counts : int[], getIndex() : int) {
  counts[getIndex()] += 5
}

var counts = new int[] {10, 20}
var callCounter = 0
bumpSlot(counts, \ -> {
  callCounter += 1
  return 1
})

print("[${counts[0]}, ${counts[1]}] calls=${callCounter}")
