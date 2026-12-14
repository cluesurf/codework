function getIndex() {
  callCounter++
  return 1
}

function bumpSlot(counts) {
  counts[getIndex()] += 5
}

BEGIN {
  callCounter = 0
  counts[0] = 10
  counts[1] = 20
  bumpSlot(counts)
  print counts[0], counts[1], callCounter
}
