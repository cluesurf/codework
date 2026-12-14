⍝ Guarded branch matching inside a dfn
classify_score ← {
  ⍵ = 100ₓ : "perfect"
  (⍵ ≥ 80ₓ) ∧ (⍵ ≤ 99ₓ) : "strong"
  (⍵ ≥ 60ₓ) ∧ (⍵ ≤ 79ₓ) : "passing"
  "retry"
}

results ← classify_score¨ [100ₓ 88ₓ 65ₓ 42ₓ]
•print results  ⍝ ["perfect" "strong" "passing" "retry"]
