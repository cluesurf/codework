⍝ Power (*) is right-associative under APL's right-to-left evaluation order.
tower ← 2 * 3 * 2     ⍝ 512  (2 * (3 * 2))
cube81 ← 3 * 4        ⍝ 81
negLit ← ¯2 * 2       ⍝ 4    (high-minus ¯ attaches to the literal)
negExpr ← - 2 * 2     ⍝ ¯4   (monadic negation applies after power)
ok ← (tower = 512) ∧ (negExpr = ¯4)
