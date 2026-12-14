-- Functions capture bindings from their lexical definition site, not callers.
let base = 10

let addBase
    : Natural -> Natural
    = \(x : Natural) -> x + base

let callerResult
    : Natural
    = let base = 100
      in  addBase 5

let _ = assert : callerResult === 15

in  { addBase, callerResult }
