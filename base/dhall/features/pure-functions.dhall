-- Every Dhall function is referentially transparent with zero I/O or mutation.
let squareSum
    : Natural -> Natural -> Natural
    = \(a : Natural) -> \(b : Natural) -> a * a + b * b

let _ = assert : squareSum 3 4 === 25

let _ = assert : squareSum 3 4 === squareSum 3 4

in  squareSum
