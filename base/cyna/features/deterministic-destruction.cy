struct ScopeGuard {
    name: string;
    log: &mut List<string>;
}

impl ScopeGuard {
    fn drop(self: &mut ScopeGuard): void {
        self.log.push("drop:" + self.name);
    }
}

fn run_guards(): List<string> {
    var log: List<string> = List<string>.new();
    {
        const outer = ScopeGuard{ name: "outer", log: &mut log };
        {
            const inner = ScopeGuard{ name: "inner", log: &mut log };
        }
    }
    return log;
}
