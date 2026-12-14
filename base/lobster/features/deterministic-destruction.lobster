// Scoped cleanup runs deterministically in reverse initialization order
class ScopeGuard:
    name: string
    log: [string]

def with_guard(name: string, log: [string], body):
    let guard = ScopeGuard { name, log }
    body(guard)
    guard.log.push("drop:" + guard.name)

let log: [string] = []
with_guard("outer", log) outer:
    with_guard("inner", log) inner:
        assert outer.name != inner.name

print(log)  // ["drop:inner", "drop:outer"]
