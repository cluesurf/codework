-- Generate browsable HTML docs with: dhall-docs --input .
{-|
Compute the total price with integer percentage tax applied.
-}
let addTaxScaled
    : Natural -> Natural -> Natural
    = \(price : Natural) -> \(ratePercent : Natural) -> price * (100 + ratePercent)

let _ = assert : addTaxScaled 200 10 === 22000

in  addTaxScaled
