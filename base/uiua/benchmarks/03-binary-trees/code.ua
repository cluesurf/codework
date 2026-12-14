MakeTree ← |1 (
  ⨬(
    □ [MakeTree -1 . MakeTree -1 .]
  | □ []
  ) ≤0 .
)

CheckTree ← |1 (
  ⨬(
    +1 /+ ≡CheckTree ⊔
  | 1
  ) =0 ⧻ ⊔ .
)

RunBinaryTrees ← (
  maxDepth ← .
  minDepth ← 4
  effMax ← ↥ (+2 minDepth) maxDepth
  stretchDepth ← +1 effMax

  stretchCheck ← CheckTree MakeTree stretchDepth
  firstLine ← □ $"stretch tree of depth _\t check: _" stretchDepth stretchCheck

  longLived ← MakeTree effMax
  depths ← + minDepth ×2 ⇡ +1 ⌊ ÷2 - minDepth effMax
  midLines ← ≡(
    d ← .
    iters ← ⁿ (- d + effMax minDepth) 2
    total ← /+ ⍥(+ CheckTree MakeTree d) iters 0
    □ $"_\t trees of depth _\t check: _" iters d total
  ) depths

  lastLine ← □ $"long lived tree of depth _\t check: _" effMax CheckTree longLived
  ⊂ firstLine ⊂ midLines lastLine
)
