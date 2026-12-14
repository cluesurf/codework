// Natural number addition specification and commutativity/identity invariants (01-nat-commutativity)

spec "nat-commutativity" {
  version "0.1.0"
}

use "@specforge/software"
use "@specforge/governance"
use "@specforge/formal"

type nat "Peano natural number (Zero or Succ(n))" {
  status verified
}

behavior add_nat "Recursive addition over Peano natural numbers" {
  status   verified
  contract "add_nat(Zero, b) == b and add_nat(Succ(a), b) == Succ(add_nat(a, b))"
  types    [nat]

  verify unit "left identity: add_nat(0, 3) == 3"
  verify unit "right identity: add_nat(3, 0) == 3"
  verify unit "commutativity sample: add_nat(2, 3) == add_nat(3, 2)"
}

invariant nat_add_right_identity "Right additive identity holds for all natural numbers" {
  status   verified
  enforced [add_nat]
  rule     "forall a: nat. add_nat(a, Zero) == a"

  verify formal "induction over a with base add_nat(Zero, Zero) == Zero"
}

invariant nat_add_succ_right "Successor shifts out of the right operand" {
  status   verified
  enforced [add_nat]
  rule     "forall a, b: nat. add_nat(a, Succ(b)) == Succ(add_nat(a, b))"

  verify formal "induction over a preserving Succ constructor"
}

invariant nat_add_commutativity "Addition is commutative for all natural numbers" {
  status   verified
  enforced [add_nat]
  depends  [nat_add_right_identity, nat_add_succ_right]
  rule     "forall a, b: nat. add_nat(a, b) == add_nat(b, a)"

  verify formal "induction over a using nat_add_right_identity and nat_add_succ_right"
}
