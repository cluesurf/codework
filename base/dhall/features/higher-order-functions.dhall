-- Higher-order functions take and invoke other functions as arguments.
let applyTwice
    : (Natural -> Natural) -> Natural -> Natural
    = \(fn : Natural -> Natural) -> \(value : Natural) -> fn (fn value)

let _ = assert : applyTwice (\(x : Natural) -> x + 3) 4 === 10

let _ = assert : applyTwice (\(x : Natural) -> x * 2) 3 === 12

in  applyTwice
