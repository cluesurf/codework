module type Monoid = {
  type t
  let empty: t
  let combine: (t, t) => t
}

module IntSumMonoid: Monoid with type t = int = {
  type t = int
  let empty = 0
  let combine = (a, b) => a + b
}

module StringConcatMonoid: Monoid with type t = string = {
  type t = string
  let empty = ""
  let combine = (a, b) => a ++ b
}

let foldAll = (type a, monoid: module(Monoid with type t = a), items: array<a>): a => {
  module M = unpack(monoid)
  items->Array.reduce(M.empty, M.combine)
}

let sum = foldAll(module(IntSumMonoid), [2, 3, 5])
let joined = foldAll(module(StringConcatMonoid), ["a", "b", "c"])
assert(sum == 10 && joined == "abc")
Console.log((sum, joined))
