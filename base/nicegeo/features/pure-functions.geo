pure def squareSum (a : Int) (b : Int) : Int :=
  a * a + b * b

theorem squareSum_referential (a b : Int) :
  squareSum a b = squareSum a b
proof
  exact refl
qed
