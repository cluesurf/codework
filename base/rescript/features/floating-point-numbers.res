let circleArea = (radius: float): float =>
  3.141592653589793 *. radius *. radius

let area = circleArea(2.5)
let posInf = 1.0 /. 0.0
let nanValue = 0.0 /. 0.0

assert(Math.abs(area -. 19.634954084936208) < 1e-12)
assert(!Float.isFinite(posInf) && posInf > 0.0)
assert(Float.isNaN(nanValue) && nanValue != nanValue)
Console.log((area, posInf, Float.isNaN(nanValue)))
