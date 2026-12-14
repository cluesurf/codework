func parallelReadSum(_ values: [Int]) async -> [Int] {
    await withTaskGroup(of: Int.self) { group in
        group.addTask { values.reduce(0, +) }
        group.addTask { values.reduce(0, +) }
        var results: [Int] = []
        for await sum in group {
            results.append(sum)
        }
        return results
    }
}
// Capturing an unsynchronized mutable var across tasks is rejected at compile time.
