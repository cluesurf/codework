class Counter
    value = 0
    func init(start)
        value = start
    func add(delta)
        value += delta

counter = new Counter(10) {
    add(5)
    add(3)
}
see counter.value + nl
