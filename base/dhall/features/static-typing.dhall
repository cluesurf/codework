-- Explicit parameter and return types are checked before normalization.
let lineTotal
    : Natural -> Natural -> Natural
    = \(unitPrice : Natural) ->
      \(quantity : Natural) ->
        unitPrice * quantity

let _ = assert : lineTotal 15 3 === 45

in  lineTotal
