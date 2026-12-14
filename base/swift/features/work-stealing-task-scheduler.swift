func sumSquaresParallel(_ limit: Int) async -> Int {
    await withTaskGroup(of: Int.self) { group in
        for value in 1...limit {
            group.addTask { value * value }
        }
        var total = 0
        for await square in group {
            total += square
        }
        return total
    }
}
