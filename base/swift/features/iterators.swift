func oddSquareSum(_ values: [Int]) -> Int {
    values.lazy
        .filter { !$0.isMultiple(of: 2) }
        .map { $0 * $0 }
        .reduce(0, +)
}

print(oddSquareSum([1, 2, 3, 4, 5]))
