access(all) struct SlotTracker {
    access(all) var counts: [Int]
    access(all) var callCounter: Int

    init(_ initial: [Int]) {
        self.counts = initial
        self.callCounter = 0
    }

    access(all) fun getIndex(): Int {
        self.callCounter += 1
        return 1
    }

    access(all) fun bumpSlot() {
        self.counts[self.getIndex()] += 5
    }
}

access(all) fun main(): [Int] {
    let tracker = SlotTracker([10, 20])
    tracker.bumpSlot()
    assert(tracker.callCounter == 1, message: "index expression evaluated once")
    return tracker.counts
}
