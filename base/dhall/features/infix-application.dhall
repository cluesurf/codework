-- Built-in binary operators (+, *, &&, ===) apply in infix position.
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

let divides
    : Natural -> Natural -> Bool
    = \(a : Natural) ->
      \(b : Natural) ->
        if Natural/isZero a then False else Natural/isZero (rem a b)

let bothChecked = divides 3 12 && (divides 5 12 == False)

let _ = assert : divides 3 12 === True

let _ = assert : divides 5 12 === False

let _ = assert : bothChecked === True

in  { divides, bothChecked }
