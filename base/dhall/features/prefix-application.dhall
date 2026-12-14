-- Function application places each operator function before its arguments.
let add
    : Natural -> Natural -> Natural
    = \(x : Natural) -> \(y : Natural) -> x + y

let mul
    : Natural -> Natural -> Natural
    = \(x : Natural) -> \(y : Natural) -> x * y

let computeScaled
    : Natural -> Natural -> Natural -> Natural
    = \(a : Natural) -> \(b : Natural) -> \(c : Natural) -> mul (add a b) c

let _ = assert : computeScaled 3 4 5 === 35

let _ = assert : computeScaled 2 6 3 === 24

in  computeScaled
