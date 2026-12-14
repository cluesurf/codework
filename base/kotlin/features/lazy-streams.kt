fun firstEvenNaturals(count: Int): List<Int> {
    val naturals = generateSequence(1) { it + 1 }
    return naturals
        .filter { it % 2 == 0 }
        .take(count)
        .toList()
}

fun main() {
    println(firstEvenNaturals(4))
}
