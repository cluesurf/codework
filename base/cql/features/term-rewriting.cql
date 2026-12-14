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

schema Term = literal : Peano {
  entities Expr
  attributes val : Expr -> Nat
}

instance Normalized = literal : Term {
  generators e : Expr
  equations e.val = add(s(s(zero)), s(zero))
}
