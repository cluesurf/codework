-- List/indexed and List/fold guarantee bounded execution; unbounded loops
-- cannot be written in Dhall and are rejected at the language level.
let leq
    : Natural -> Natural -> Bool
    = \(a : Natural) -> \(b : Natural) -> Natural/isZero (Natural/subtract b a)

let scanHeader
    : List Natural -> Natural
    = \(header : List Natural) ->
        List/fold
          { index : Natural, value : Natural }
          (List/indexed Natural header)
          Natural
          ( \(entry : { index : Natural, value : Natural }) ->
            \(acc : Natural) ->
              if leq entry.index 7 then acc + entry.value else acc
          )
          0

let _ = assert : scanHeader [ 10, 20, 30, 40 ] === 100

let _ = assert : scanHeader [ 1, 1, 1, 1, 1, 1, 1, 1, 99 ] === 8

in  scanHeader
