MakeTree ← |1 (
  ⨬(
    □ [⊃(MakeTree|MakeTree) -1]
  | □ [] ◌
  ) ≤0 .
)

CheckTree ← |1 (
  ⨬(
    +1 /+ ≡CheckTree °□
  | 1 ◌
  ) =0 ⧻ °□ .
)

ItersFor ← |2 (
  ⁿ : 2 - ⊃(∘|+4 ⋅∘)
)

SumDepth ← |2 (
  ◌ ⍥(⊃(∘|+ CheckTree MakeTree)) ⊃(⋅∘|∘|0)
)

FormatDepthLine ← |2 (
  □ $"_\t trees of depth _\t check: _" ⊃(ItersFor|∘|SumDepth ⊃(∘|ItersFor))
)

StretchLine ← |1 (
  □ $"stretch tree of depth _\t check: _" ⊃(∘|CheckTree MakeTree) +1
)

MidLines ← |1 (
  ≡FormatDepthLine ⊃(+4 ×2 ⇡ +1 ⌊ ÷2 -4|∘)
)

RunBinaryTrees ← |1 (
  ⊂ ⊃(
    StretchLine
  | ⊂ ⊃(
      MidLines ⋅∘
    | □ $"long lived tree of depth _\t check: _" ⊃(⋅∘|CheckTree ∘)
    ) ⊃(MakeTree|∘)
  ) ↥6
)
