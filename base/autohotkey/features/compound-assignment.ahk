#Requires AutoHotkey v2.0

callCounter := 0

GetIndex() {
    global callCounter
    callCounter += 1
    return 2
}

BumpSlot(counts, getIndex) {
    counts[getIndex()] += 5
}

values := [10, 20, 30]
BumpSlot(values, GetIndex)
; values[2] == 25 and callCounter == 1
