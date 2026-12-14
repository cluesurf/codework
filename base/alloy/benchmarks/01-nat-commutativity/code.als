module code

open util/ordering[Nat]

sig Nat {}

one sig Arith {
  add: Nat -> Nat -> lone Nat
}

fact addAxioms {
  all b: Nat | Arith.add[first, b] = b
  all a, b: Nat | some a.next implies Arith.add[a.next, b] = (Arith.add[a, b]).next
}

pred rightIdentity[a: Nat] {
  Arith.add[a, first] = a
}

pred commutative[a, b: Nat] {
  Arith.add[a, b] = Arith.add[b, a]
}
