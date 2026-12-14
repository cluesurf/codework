-- Double a non-negative integer by multiplying by two.
let doubleValue
    : Natural -> Natural
    = \(n : Natural) -> n * 2 -- multiply input by 2

let _ = assert : doubleValue 6 === 12

let _ = assert : doubleValue 0 === 0

in  doubleValue
