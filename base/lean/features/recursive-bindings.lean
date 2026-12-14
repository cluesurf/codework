def factorialFive : Nat :=
  let rec factorial : Nat → Nat
    | 0 => 1
    | n + 1 => (n + 1) * factorial n
  factorial 5

theorem factorialCheck : factorialFive = 120 :=
  rfl
