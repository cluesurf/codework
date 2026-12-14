func countUp(to limit: Int) -> AsyncStream<Int> {
    AsyncStream { continuation in
        Task {
            if limit > 0 {
                for value in 1...limit {
                    continuation.yield(value)
                }
            }
            continuation.finish()
        }
    }
}

func sumAsyncStream(_ limit: Int) async -> Int {
    var total = 0
    for await value in countUp(to: limit) {
        total += value
    }
    return total
}

print(await sumAsyncStream(3))
print(await sumAsyncStream(0))
