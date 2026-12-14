func sumEvenRange(from start: Int, through end: Int, by step: Int) -> Int {
    var total = 0
    for value in stride(from: start, through: end, by: step) {
        total += value
    }
    return total
}

print(sumEvenRange(from: 2, through: 10, by: 2))
