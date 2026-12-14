let codeFor = (color: [#Red | #Blue]): int =>
  switch color {
  | #Red => 1
  | #Blue => 2
  }

let wideHandler = (color: [#Red | #Blue | #Green]): string =>
  switch color {
  | #Red => "warm"
  | #Blue | #Green => "cool"
  }

let narrow: [#Red | #Blue] = #Blue
let redCode = codeFor(#Red)
let tone = wideHandler((narrow :> [#Red | #Blue | #Green]))

assert(redCode == 1)
assert(tone == "cool")
Console.log((redCode, tone))
