class Counter(var value: Int) {
    fun add(delta: Int) {
        value += delta
    }
}

val counter = Counter(10).apply {
    add(5)
    add(3)
}

println(counter.value)
