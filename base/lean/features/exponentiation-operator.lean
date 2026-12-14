-- `^` is right-associative (`2 ^ 3 ^ 2 = 2 ^ (3 ^ 2) = 512`) and binds tighter than unary `-`.
def tower : Nat := 2 ^ 3 ^ 2
def threeToFour : Nat := 3 ^ 4
def negatedSquare : Int := -(2 : Int) ^ 2

theorem powerResults :
    tower = 512 ∧ threeToFour = 81 ∧ negatedSquare = -4 :=
  ⟨rfl, rfl, rfl⟩
