-- All bindings in Dhall are immutable by default; updates derive new values.
let base = 10

let next = base + 5

let increment
    : Natural -> Natural
    = \(n : Natural) -> n + 1

let count = increment (increment 0)

let _ = assert : base === 10

let _ = assert : next === 15

let _ = assert : count === 2

in  { base, next, count }
