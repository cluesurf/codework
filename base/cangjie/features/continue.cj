func sumPositive(items: Array<Int64>): Int64 {
    var total = 0
    for (item in items) {
        if (item < 0) {
            continue
        }
        total += item
    }
    return total
}

main() {
    println(sumPositive([3, -1, 4, -2, 5]))
    println(sumPositive([-5, -1]))
}
