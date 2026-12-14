module type Distance = {
  type t
  let ofInt: int => t
  let add: (t, t) => t
  let toInt: t => int
}

module Meters: Distance = {
  type t = int
  let ofInt = n => n
  let add = (a, b) => a + b
  let toInt = d => d
}

let total = Meters.toInt(Meters.add(Meters.ofInt(3), Meters.ofInt(4)))
// `Meters.ofInt(3) + 4` fails at compile time because `Meters.t` is abstract outside `Meters`.

assert(total == 7)
Console.log(total)
