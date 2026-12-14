final class Log {
    var entries: [String] = []
}

struct ScopeGuard: ~Copyable {
    let name: String
    let log: Log

    deinit {
        log.entries.append("drop:\(name)")
    }
}

let log = Log()
do {
    let outer = ScopeGuard(name: "outer", log: log)
    do {
        let inner = ScopeGuard(name: "inner", log: log)
        _ = inner
    }
    _ = outer
}
print(log.entries)
