-- Dhall provides IEEE-754 Double literals (including Infinity and NaN)
-- and Double/show; arithmetic operators are restricted to Natural.
let pi : Double = 3.141592653589793

let radius : Double = 2.5

let circleArea : Double = 19.634954084936208

let positiveInfinity : Double = Infinity

let negativeInfinity : Double = -Infinity

let indeterminate : Double = NaN

let _ = assert : Double/show radius === "2.5"

let _ = assert : Double/show positiveInfinity === "Infinity"

let _ = assert : Double/show indeterminate === "NaN"

in  { pi, radius, circleArea, positiveInfinity, negativeInfinity, indeterminate }
