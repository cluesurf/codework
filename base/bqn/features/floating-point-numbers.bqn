# IEEE-754 double precision floats with infinity (∞) and NaN semantics
CircleArea ← { π × 𝕩 × 𝕩 }

area  ← CircleArea 2.5   # 19.634954084936208
inf   ← 1.0 ÷ 0.0        # ∞
nan   ← 0.0 ÷ 0.0        # NaN
isInf ← inf = ∞          # 1 (true)
isNaN ← nan ≠ nan        # 1 (true)
⟨area, isInf, isNaN⟩
