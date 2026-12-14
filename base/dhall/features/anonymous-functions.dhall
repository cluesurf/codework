-- Anonymous lambdas capture enclosing parameters and evaluate as values.
let makeAdder
    : Natural -> Natural -> Natural
    = \(step : Natural) -> \(value : Natural) -> value + step

let addFive = makeAdder 5

let _ = assert : addFive 7 === 12

let _ = assert : makeAdder 10 3 === 13

in  { makeAdder, addFive }
