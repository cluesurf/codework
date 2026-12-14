callCounter = 0

func getIndex()
    callCounter++
    return 2

func bumpSlot(counts, indexFn)
    counts[call indexFn()] += 5

counts = [10, 20, 30]
bumpSlot(counts, :getIndex)
see counts[2] + nl
see callCounter + nl
