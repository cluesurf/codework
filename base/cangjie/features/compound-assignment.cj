class CallCounter {
    public var calls: Int64 = 0
}

func bumpSlot(counts: Array<Int64>, getIndex: () -> Int64): Unit {
    counts[getIndex()] += 5
}

main() {
    let counts = [10, 20]
    let counter = CallCounter()
    bumpSlot(counts) { =>
        counter.calls += 1
        return 1
    }
    println("[${counts[0]}, ${counts[1]}] calls=${counter.calls}")
}
