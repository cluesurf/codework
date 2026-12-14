-- Inline if/then/else expressions produce typed values directly.
let geq
    : Natural -> Natural -> Bool
    = \(a : Natural) -> \(b : Natural) -> Natural/isZero (Natural/subtract a b)

let classify
    : Natural -> Text
    = \(temp : Natural) ->
        let tier =
              if    geq temp 30
              then  "hot"
              else  if geq temp 15
              then  "mild"
              else  "cold"
        in  tier

let _ = assert : classify 32 === "hot"

let _ = assert : classify 20 === "mild"

let _ = assert : classify 5 === "cold"

in  classify
