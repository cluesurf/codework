callCounter = 0

bumpSlot = (counts, getIndex) ->
  counts[getIndex()] += 5

counts = [1, 2, 3]
bumpSlot counts, ->
  callCounter += 1
  1
console.log counts[1], callCounter
