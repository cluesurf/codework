var callCounter := 0
def getIndex() :int {
    callCounter += 1
    return 1
}

def bumpSlot(counts, indexFn) {
    counts[indexFn()] += 5
}

def counts := [10, 20, 30].diverge()
bumpSlot(counts, getIndex)
println([counts.snapshot(), callCounter])
