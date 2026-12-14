-- Functions are ordinary values that can be stored in lists and folded.
let addOne
    : Natural -> Natural
    = \(n : Natural) -> n + 1

let square
    : Natural -> Natural
    = \(n : Natural) -> n * n

let applyAll
    : List (Natural -> Natural) -> Natural -> Natural
    = \(fns : List (Natural -> Natural)) ->
      \(start : Natural) ->
        List/fold
          (Natural -> Natural)
          (List/reverse (Natural -> Natural) fns)
          Natural
          (\(fn : Natural -> Natural) -> \(acc : Natural) -> fn acc)
          start

let _ = assert : applyAll [ addOne, square ] 3 === 16

in  { addOne, square, applyAll }
