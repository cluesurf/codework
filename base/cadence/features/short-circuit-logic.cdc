access(all) struct Probe {
    access(all) var count: Int

    init() {
        self.count = 0
    }

    access(all) fun safeDivides(_ divisor: Int, _ dividend: Int): Bool {
        return divisor != 0 && (dividend % divisor == 0)
    }

    access(all) fun probeSideEffect(): Bool {
        self.count += 1
        return true
    }
}

access(all) fun main(): Bool {
    let probe = Probe()
    let zeroCheck = probe.safeDivides(0, 10)
    let skipped = true || probe.probeSideEffect()
    return !zeroCheck && skipped && probe.count == 0
}
