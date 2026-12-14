access(all) struct SecretCounter {
    access(self) var count: Int

    init() {
        self.count = 0
    }

    access(all) fun next(): Int {
        self.count += 1
        return self.count
    }
}

access(all) fun main(): [Int] {
    let counter = SecretCounter()
    // Reading or writing `counter.count` here fails statically because `count` is access(self).
    return [counter.next(), counter.next()]
}
