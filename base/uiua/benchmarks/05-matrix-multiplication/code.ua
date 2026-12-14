FormatFixed6 ← (
  v ← .
  clean ← ⨬(v|0) < 1e-12 ⌵ v
  isNeg ← <0 clean
  scaled ← ⌊ +0.5 × 1000000 ⌵ clean
  whole ← ⌊ ÷ 1000000 scaled
  frac ← ◿ 1000000 scaled
  fraw ← °⋕ frac
  pad ← ▽ (↥0 - ⧻ fraw 6) @0
  fstr ← ⊂ pad fraw
  sign ← ⨬(""|"-" ) × isNeg >0 scaled
  $"__._" sign whole fstr
)

ParseMatrices ← (
  raw ← .
  ws ← ↥ (= @\s raw) ↥ (= @\t raw) ↥ (= @\n raw) (= @\r raw)
  toks ← ⊜□ ¬ ws raw
  nums ← ≡(⋕ ⊔) toks
  n ← ⊢ nums
  cnt ← × n n
  vals ← ↘1 nums
  left ← ↯ [n n] ↙ cnt vals
  right ← ↯ [n n] ↙ cnt ↘ cnt vals
  [□ n □ left □ right]
)

MultiplyMatrices ← (
  data ← .
  n ← ⊔ ⊡0 data
  left ← ⊔ ⊡1 data
  right ← ⊔ ⊡2 data
  prod ← ⊞(/+×) left ⍉ right
  tr ← /+ ⊡ (⊞= ⇡n ⇡n) prod
  total ← /+ ♭ prod
  mid ← ⌊ ÷2 n
  c00 ← ⊡ [0 0] prod
  cmid ← ⊡ [mid mid] prod
  clast ← ⊡ [-1 n -1 n] prod
  [
    □ $"size _" n
    □ $"trace _" FormatFixed6 tr
    □ $"sum _" FormatFixed6 total
    □ $"corners _ _ _" FormatFixed6 c00 FormatFixed6 cmid FormatFixed6 clast
  ]
)
