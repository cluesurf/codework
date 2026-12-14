module slots

pub def bumpSlot(counts: mut list<int>, getIndex: () -> int) {
    counts[getIndex()] += 5
}

test "compound assignment evaluates index once" {
    let mut counts = [10, 20, 30]
    let mut callCounter = 0
    bumpSlot(counts, || -> int { callCounter += 1; return 1 })
    assert callCounter == 1
    assert counts[1] == 25
}
