structure ScopeGuard where
  name : String

def runScoped : Array String := Id.run do
  let mut log : Array String := #[]
  let outer : ScopeGuard := { name := "outer" }
  do
    let inner : ScopeGuard := { name := "inner" }
    log := log.push ("drop:" ++ inner.name)
  log := log.push ("drop:" ++ outer.name)
  return log

#eval runScoped -- #["drop:inner", "drop:outer"]
