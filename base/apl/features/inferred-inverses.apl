⍝ Power ¯1 (⍣¯1) derives the inverse of composed primitive transforms automatically.
CtoF ← 32∘+ ∘ (1.8∘×)
FtoC ← CtoF⍣¯1

boiling ← FtoC 212    ⍝ 100
freezing ← FtoC 32    ⍝ 0
