# Power (⋆) evaluates right-to-left and binds tighter than unary negation (-)
nested   ← 2 ⋆ 3 ⋆ 2   # 2 ⋆ (3 ⋆ 2) = 512
basic    ← 3 ⋆ 4       # 81
negAfter ← - 2 ⋆ 2     # -(2 ⋆ 2) = ¯4
negBase  ← ¯2 ⋆ 2      # (¯2) ⋆ 2 = 4
⟨nested, basic, negAfter, negBase⟩
