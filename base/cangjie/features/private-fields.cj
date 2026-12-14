class SecretCounter {
    private var count: Int64 = 0

    public func next(): Int64 {
        this.count += 1
        return this.count
    }
}

main() {
    let counter = SecretCounter()
    println(counter.next())
    println(counter.next())
    // println(counter.count) // compile error: `count` is private to SecretCounter
}
