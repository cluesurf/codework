# Throw with Assert (!) on invalid input and recover with Catch (⎊)
ParsePositive ← {
  "must be positive" ! (0 < ≠𝕩) ∧ ('-' ≠ ⊑𝕩) ∧ ('¯' ≠ ⊑𝕩)
  "invalid digits" ! ∧´ (𝕩 ≥ '0') ∧ (𝕩 ≤ '9')
  val ← +´ (𝕩 - '0') × 10 ⋆ ⌽ ↕ ≠𝕩
  "must be positive" ! val > 0
  val
}

SafePositive ← ParsePositive⎊(0˙)

⟨SafePositive "12", SafePositive "-4"⟩   # ⟨12, 0⟩
