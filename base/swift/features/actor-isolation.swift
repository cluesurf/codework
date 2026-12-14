actor Counter {
    private var value = 0

    func increment(_ delta: Int) {
        value += delta
    }

    func current() -> Int {
        value
    }
}

func runActorCounter(_ first: Int, _ second: Int) async -> Int {
    let counter = Counter()
    async let a: Void = counter.increment(first)
    async let b: Void = counter.increment(second)
    _ = await (a, b)
    return await counter.current()
}
