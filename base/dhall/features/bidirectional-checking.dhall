-- Type checking flows expected signatures inward and synthesizes call results.
let applyToTen
    : (Natural -> Natural) -> Natural
    = \(fn : Natural -> Natural) -> fn 10

let incremented
    : Natural
    = applyToTen (\(x : Natural) -> x + 1)

let doubled
    : Natural
    = applyToTen (\(x : Natural) -> x * 2)

let _ = assert : incremented === 11

let _ = assert : doubled === 20

in  { applyToTen, incremented, doubled }
