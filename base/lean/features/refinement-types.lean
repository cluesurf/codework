abbrev NonZero := { x : Int // x ≠ 0 }

def divide (numerator : Int) (denominator : NonZero) : Int :=
  numerator / denominator.val

def quotient : Int :=
  divide 20 ⟨4, by decide⟩
-- `divide 20 ⟨0, _⟩` cannot compile because `0 ≠ 0` is unprovable.
