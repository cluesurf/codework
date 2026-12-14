typeside Peano = literal {
  types Nat
  constants zero : Nat
  functions
    s : Nat -> Nat
    add : Nat, Nat -> Nat
  equations
    forall y:Nat, add(zero, y) = y
    forall x y:Nat, add(s(x), y) = s(add(x, y))
}

schema Check = literal : Peano {
  entities Proof
  attributes lhs rhs : Proof -> Nat
}

instance Refl = literal : Check {
  generators p : Proof
  equations p.lhs = add(s(s(zero)), s(s(s(zero)))) p.rhs = s(s(s(s(s(zero)))))
}
