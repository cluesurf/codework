int callCounter = 0

void bumpSlot(List<Integer> counts, Closure<Integer> getIndex) {
    counts[getIndex()] += 5
}

def counts = [10, 20]
bumpSlot(counts) {
    callCounter++
    return 1
}

assert counts == [10, 25]
assert callCounter == 1
println([counts, callCounter])
