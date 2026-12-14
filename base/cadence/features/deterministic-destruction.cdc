access(all) resource ScopeGuard {
    access(all) let name: String

    // Cadence 1.0 emits ResourceDestroyed deterministically at explicit `destroy`.
    access(all) event ResourceDestroyed(name: String = self.name)

    init(_ name: String) {
        self.name = name
    }
}

access(all) fun main(): [String] {
    var log: [String] = []
    let outer <- create ScopeGuard("outer")
    let inner <- create ScopeGuard("inner")
    log.append("drop:".concat(inner.name))
    destroy inner
    log.append("drop:".concat(outer.name))
    destroy outer
    return log
}
