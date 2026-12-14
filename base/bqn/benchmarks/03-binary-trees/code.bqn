FmtInt ← {
  𝕩 = 0 ? "0" ;
  digits ← ""
  n ← 𝕩
  {
    n > 0 ?
    digits ↩ ('0' + 10 | n) ∾ digits
    n ↩ ⌊ n ÷ 10
    𝕊 @
  ; @ } @
  digits
}

MakeTree ← {
  𝕩 ≤ 0 ? ⟨⟩ ;
  ⟨𝕊 𝕩 - 1, 𝕊 𝕩 - 1⟩
}

CheckTree ← {
  0 = ≠𝕩 ? 1 ;
  1 + (𝕊 0⊑𝕩) + (𝕊 1⊑𝕩)
}

RunBinaryTrees ⇐ {
  maxDepth ← 𝕩
  minDepth ← 4
  effMax ← (minDepth + 2) ⌈ maxDepth
  stretchDepth ← effMax + 1
  tab ← ⟨@ + 9⟩
  lines ← ⟨⟩

  stretch ← MakeTree stretchDepth
  lines ↩ lines ∾ ⟨"stretch tree of depth " ∾ (FmtInt stretchDepth) ∾ tab ∾ " check: " ∾ (FmtInt CheckTree stretch)⟩
  stretch ↩ ⟨⟩

  longLived ← MakeTree effMax
  depth ← minDepth
  {
    depth > effMax ? @ ;
    count ← 2 ⋆ (effMax - depth + minDepth)
    total ← 0
    i ← 0
    { i < count ? total ↩ total + CheckTree MakeTree depth ⋄ i ↩ i + 1 ⋄ 𝕊 @ ; @ } @
    lines ↩ lines ∾ ⟨(FmtInt count) ∾ tab ∾ " trees of depth " ∾ (FmtInt depth) ∾ tab ∾ " check: " ∾ (FmtInt total)⟩
    depth ↩ depth + 2
    𝕊 @
  } @

  lines ∾ ⟨"long lived tree of depth " ∾ (FmtInt effMax) ∾ tab ∾ " check: " ∾ (FmtInt CheckTree longLived)⟩
}
