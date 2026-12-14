module type Ordered = {
  type t
  let equal: (t, t) => bool
}

module MakeSet = (Ord: Ordered): {
  type t
  let singleton: Ord.t => t
  let mem: (Ord.t, t) => bool
} => {
  type t = array<Ord.t>
  let singleton = item => [item]
  let mem = (target, items) => items->Array.some(entry => Ord.equal(entry, target))
}

module IntOrd: Ordered with type t = int = {
  type t = int
  let equal = (a, b) => a == b
}

module S1 = MakeSet(IntOrd)
module S2 = MakeSet(IntOrd)

// S1.t and S2.t are statically identical because MakeSet is applicative on IntOrd.
let found = S2.mem(3, S1.singleton(3))
assert(found == true)
Console.log(found)
