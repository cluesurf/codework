func bumpSlot(_ counts: inout [Int], _ getIndex: () -> Int) {
    counts[getIndex()] += 5
}

var counts = [10, 20]
var callCounter = 0
bumpSlot(&counts) {
    callCounter += 1
    return 1
}

print(counts)
print(callCounter)
