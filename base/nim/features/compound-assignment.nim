proc bumpSlot(counts: var seq[int], getIndex: proc(): int) =
  counts[getIndex()] += 5

proc demo() =
  var counts = @[10, 20]
  var callCounter = 0
  let getIndex = proc(): int =
    inc callCounter
    1
  bumpSlot(counts, getIndex)
  echo counts, " ", callCounter

demo()
