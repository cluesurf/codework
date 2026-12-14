fun bumpSlot(counts: IntArray, getIndex: () -> Int) {
    counts[getIndex()] += 5
}

fun main() {
    val counts = intArrayOf(10, 20)
    var callCounter = 0
    bumpSlot(counts) {
        callCounter += 1
        1
    }
    println(counts.toList())
    println(callCounter)
}
