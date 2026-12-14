inductive Even : Nat → Prop where
  | evZero : Even 0
  | evStep : Even n → Even (n + 2)

theorem evenFour : Even 4 :=
  Even.evStep (Even.evStep Even.evZero)

theorem notEvenThree : ¬ Even 3 := by
  intro h
  cases h with
  | evStep h1 => cases h1
