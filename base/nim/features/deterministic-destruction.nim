type
  ScopeGuard = object
    name: string
    log: ptr seq[string]

proc `=destroy`(guard: ScopeGuard) =
  if guard.log != nil:
    guard.log[].add("drop:" & guard.name)
  `=destroy`(guard.name)

proc demo(): seq[string] =
  var log: seq[string] = @[]
  block:
    let outer = ScopeGuard(name: "outer", log: addr log)
    block:
      let inner = ScopeGuard(name: "inner", log: addr log)
      discard inner
    discard outer
  log

echo demo()
