access(all) struct Counter {
    access(all) var value: Int

    init(_ initial: Int) {
        self.value = initial
    }

    access(all) fun bump(_ delta: Int) {
        post {
            self.value == before(self.value) + delta: "counter did not advance by delta"
        }
        self.value += delta
    }
}

access(all) fun main(): Int {
    let counter = Counter(10)
    counter.bump(3)
    return counter.value
}
