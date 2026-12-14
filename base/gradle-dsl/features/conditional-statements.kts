fun recordSign(value: Int, log: MutableList<String>) {
    if (value > 0) {
        log.add("pos")
    } else if (value == 0) {
        log.add("zero")
    } else {
        log.add("neg")
    }
}

val entries = mutableListOf<String>()
recordSign(4, entries)
recordSign(0, entries)
recordSign(-9, entries)
println(entries)
