# Guarded block predicates emulate multi-branch pattern matching over ranges
ClassifyScore ← {
  𝕩 = 100 ? "perfect" ;
  (𝕩 ≥ 80) ∧ (𝕩 ≤ 99) ? "strong" ;
  (𝕩 ≥ 60) ∧ (𝕩 ≤ 79) ? "passing" ;
  "retry"
}

⟨ClassifyScore 100, ClassifyScore 88, ClassifyScore 65, ClassifyScore 42⟩
