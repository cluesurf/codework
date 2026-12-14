LowerAscii ← |1 (
  + @\0 + : ×32 × ⊃(≥65|≤90) . - @\0
)

IsLower ← |1 (
  × ⊃(≥@a|≤@z)
)

ExtractWords ← |1 (
  ⊜□ ⊃(IsLower|∘) LowerAscii
)

SortUniqCounts ← |1.2 (
  ⊃(
    ⊏ ⊃(⍖ ⋅∘|∘)
  | ⊏ ⊃(⍖ ⋅∘|⋅∘)
  ) ⊃(
    ◴
  | ⊕⧻ ⊃(⊗ ⊃(∘|◴)|∘)
  )
)

TopLines ← |3 (
  ≡(□ $"_ _" °□) ⊃(
    ↙ ⊃(↧ ⊃(↥0 ∘|⧻ ⋅∘)|⋅∘)
  | ↙ ⊃(↧ ⊃(↥0 ∘|⧻ ⋅∘)|⋅⋅∘)
  )
)

CountNonEmpty ← |2 (
  ⊂ ⊃(
    TopLines ⊃(∘|⋅⋅∘|⋅⋅⋅∘)
  | □ $"total _ unique _" ⊃(⋅∘|⧻ ⋅⋅∘)
  ) ⊃(
    ∘
  | ⧻ ⋅∘
  | SortUniqCounts ⊏ ⍏ . ⋅∘
  )
)

CountWords ← |2 (
  ⨬(
    CountNonEmpty
  | ◌◌ [□ "total 0 unique 0"]
  ) ⊃(=0 ⧻ ⋅∘|∘|⋅∘) ⊙ExtractWords
)
