-- Typecheck-time assertions verify invariants via assert : lhs === rhs.
let divNat
    : Natural -> Natural -> Natural
    = \(numerator : Natural) ->
      \(denominator : Natural) ->
        ( Natural/fold
            numerator
            { q : Natural, r : Natural }
            ( \(s : { q : Natural, r : Natural }) ->
                let nextR = s.r + 1
                in  if    Natural/isZero (Natural/subtract nextR denominator)
                    then  { q = s.q + 1, r = 0 }
                    else  { q = s.q, r = nextR }
            )
            { q = 0, r = 0 }
        ).q

let positiveRatio
    : Natural -> Natural -> Optional Natural
    = \(numerator : Natural) ->
      \(denominator : Natural) ->
        if    Natural/isZero denominator
        then  None Natural
        else  Some (divNat numerator denominator)

let _ = assert : positiveRatio 10 2 === Some 5

let _ = assert : positiveRatio 10 0 === None Natural

in  positiveRatio
