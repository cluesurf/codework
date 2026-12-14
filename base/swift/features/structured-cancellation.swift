enum ScopeError: Error {
    case fastFailed
}

func runScope(failFast: Bool) async -> Bool {
    var slowCancelled = false
    do {
        try await withThrowingTaskGroup(of: Void.self) { group in
            group.addTask {
                if failFast { throw ScopeError.fastFailed }
            }
            group.addTask {
                while !Task.isCancelled { await Task.yield() }
            }
            try await group.next()
            group.cancelAll()
        }
    } catch {
        slowCancelled = true
    }
    return slowCancelled
}
