-- Returned closures retain captured outer bindings after creation.
let makeAdder
    : Natural -> Natural -> Natural
    = \(offset : Natural) -> \(value : Natural) -> value + offset

let addSeven = makeAdder 7

let addTen = makeAdder 10

let _ = assert : addSeven 5 === 12

let _ = assert : addTen 5 === 15

in  { makeAdder, addSeven, addTen }
