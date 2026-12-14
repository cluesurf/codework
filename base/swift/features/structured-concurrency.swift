func scopedSum() async -> Int {
    await withTaskGroup(of: Int.self) { group in
        group.addTask { 2 * 21 }
        group.addTask { 1 + 1 }
        var total = 0
        for await value in group {
            total += value
        }
        return total
    }
}
