PadSix ← |1 (
  ⊂ ▽ : @0 ↥0 - : 6 ⧻ .
)

FormatFixedSix ← |1 (
  $"__._" ⊃(
    ⨬("" | "-") × ⊃(<0 | >0 ⌊ +0.5 × 1000000 ⌵)
  | ⌊ ÷ 1000000 ⌊ +0.5 × 1000000 ⌵
  | PadSix $"_" ◿ 1000000 ⌊ +0.5 × 1000000 ⌵
  ) ⨬(∘ | ◌ 0) < 1e-12 ⌵ .
)

IsWs ← |1 (
  ↥ ⊃(=@\s | ↥ ⊃(=@\t | ↥ ⊃(=@\n | =@\r)))
)

SplitMats ← |2 (
  [⊃(
    □ ∘
  | □ ↯ ⊃([. .] ∘ | ↙ ⊃(× . . ∘ | ⋅∘))
  | □ ↯ ⊃([. .] ∘ | ↙ ⊃(× . . ∘ | ↘ ⊃(× . . ∘ | ⋅∘)))
  )]
)

ParseMatrices ← |1 (
  SplitMats ⊃(⊢ | ↘1) ≡(⋕ °□) ⊜□ ⊃(¬ IsWs | ∘)
)

SummarizeMat ← |2 (
  [⊃(
    □ $"size _" ∘
  | □ $"trace _" FormatFixedSix /+ ≡⊡ ⊃(⇡⧻ | ∘) ⋅∘
  | □ $"sum _" FormatFixedSix /+ ♭ ⋅∘
  | □ $"corners _ _ _" ⊃(
      FormatFixedSix ⊢ ⊢ ⋅∘
    | FormatFixedSix ⊡ ⊃([. .] ⌊ ÷2 ∘ | ⋅∘)
    | FormatFixedSix ⊣ ⊣ ⋅∘
    )
  )]
)

MultiplyMatrices ← |1 (
  SummarizeMat ⊃(°□ ⊡0 | ⊞(/+×) ⊃(°□ ⊡1 | ⍉ °□ ⊡2))
)
