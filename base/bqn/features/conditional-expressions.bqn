# Bind an immutable tier directly from a predicate expression block
Classify ← {
  temp ← 𝕩
  tier ← {
    temp ≥ 30 ? "hot" ;
    temp ≥ 15 ? "mild" ;
    "cold"
  }
  tier
}

⟨Classify 32, Classify 20, Classify 5⟩   # ⟨"hot", "mild", "cold"⟩
