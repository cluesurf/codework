linear struct ScopeGuard {
    name: str
}

ScopeGuard.Drop(self, log: mut List[str], a: &Arena) {
    ScopeGuard(name) := self
    entry := a.Fmt("drop:{name}", (name)) else { return }
    log.Push(entry) else {}
}

export Main(sys: &System): WriteError!void {
    var log := List[str].New(sys.arena)
    {
        outer := ScopeGuard(name: "outer")
        defer outer.Drop(mut log, sys.arena)
        {
            inner := ScopeGuard(name: "inner")
            defer inner.Drop(mut log, sys.arena)
        }
    }
    try sys.Print("{log}\n", (log: &log))
}
