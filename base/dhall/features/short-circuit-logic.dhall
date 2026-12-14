-- Boolean operators && and || short-circuit when the left operand decides.
let rem
    : Natural -> Natural -> Natural
    = \(divisor : Natural) ->
      \(dividend : Natural) ->
        Natural/fold
          dividend
          Natural
          ( \(r : Natural) ->
              let next = r + 1
              in  if Natural/isZero (Natural/subtract next divisor) then 0 else next
          )
          0

let safeDivides
    : Natural -> Natural -> Bool
    = \(divisor : Natural) ->
      \(dividend : Natural) ->
        (Natural/isZero divisor == False) && Natural/isZero (rem divisor dividend)

let _ = assert : safeDivides 0 10 === False

let _ = assert : safeDivides 2 10 === True

let _ = assert : (True || False) === True

in  safeDivides
