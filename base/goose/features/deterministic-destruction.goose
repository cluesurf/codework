struct ScopeGuard {
    name: u8[:],
}

fn releaseGuard(guard: ScopeGuard, log: u8[:][>..]) {
    log.push("drop:" + guard.name);
}

fn runScopes(log: u8[:][>..]) {
    let outer = ScopeGuard { "outer" };
    defer { releaseGuard(outer, log); }
    {
        let inner = ScopeGuard { "inner" };
        defer { releaseGuard(inner, log); }
    }
}

fn main() {
    var log: u8[:][>..] = [];
    runScopes(log);
    print(log[0], " ", log[1]); // drop:inner drop:outer
}
