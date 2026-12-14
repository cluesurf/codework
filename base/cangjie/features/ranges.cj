func sumEvenRange(start: Int64, end: Int64, step: Int64): Int64 {
    var total = 0
    for (value in start..=end:step) {
        total += value
    }
    return total
}

main() {
    println(sumEvenRange(2, 10, 2))
}
