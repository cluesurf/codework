def add (a b : Int) : Int :=
  a + b

-- Inline compile-time test assertions run directly by `lean` with zero external framework.
#guard add 2 3 == 5
example : add 2 3 = 5 := rfl
