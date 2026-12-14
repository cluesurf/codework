module test

open code

assert checkRightIdentity {
  all a: Nat | rightIdentity[a]
}

assert checkCommutativity {
  all a, b: Nat | commutative[a, b]
}

check checkRightIdentity for 8 Nat
check checkCommutativity for 8 Nat
