class Counter {
    public var int value

    new(int initial) {
        this.value = initial
    }

    def void add(int delta) {
        value += delta
    }
}

class ImplicitReceiver {
    def static void main(String[] args) {
        val counter = new Counter(10) => [
            add(5)
            add(3)
        ]
        println(counter.value) // 18
    }
}
