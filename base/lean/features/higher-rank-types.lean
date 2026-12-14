def applyToBoth
    (transform : ∀ {α : Type}, List α → Nat)
    (numbers : List Int)
    (words : List String) : Nat × Nat :=
  (transform numbers, transform words)

def counts : Nat × Nat :=
  applyToBoth List.length [1, 2, 3] ["a", "b"]

theorem countsCheck : counts = (3, 2) :=
  rfl
