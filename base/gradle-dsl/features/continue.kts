fun sumPositive(items: List<Int>): Int {
    var total = 0
    for (item in items) {
        if (item < 0) {
            continue
        }
        total += item
    }
    return total
}

println(sumPositive(listOf(3, -1, 4, -2, 5)))
println(sumPositive(listOf(-5, -1)))
