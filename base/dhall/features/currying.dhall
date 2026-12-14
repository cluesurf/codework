-- Multi-argument functions are nested unary lambdas that specialize naturally.
let multiply
    : Natural -> Natural -> Natural
    = \(a : Natural) -> \(b : Natural) -> a * b

let double = multiply 2

let _ = assert : double 9 === 18

let _ = assert : multiply 2 9 === 18

in  { multiply, double }
