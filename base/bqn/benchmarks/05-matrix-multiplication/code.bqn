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

FormatFixed6 ← {
  clean ← { (|𝕩) < 1e¯12 ? 0 ; 𝕩 } 𝕩
  isNeg ← clean < 0
  scaled ← ⌊ 0.5 + 1000000 × |clean
  whole ← ⌊ scaled ÷ 1000000
  frac ← 1000000 | scaled
  fraw ← FmtInt frac
  fstr ← ((0 ⌈ 6 - ≠fraw) ⥊ '0') ∾ fraw
  sign ← { isNeg ∧ (scaled > 0) ? "-" ; "" } @
  sign ∾ (FmtInt whole) ∾ "." ∾ fstr
}

ParseNum ← {
  bqnStr ← { 𝕩 = '-' ? '¯' ; 𝕩 }¨ 𝕩
  •BQN bqnStr
}

ParseMatrices ⇐ {
  raw ← 𝕩
  ws ← (raw = ' ') ∨ (raw = @+9) ∨ (raw = @+10) ∨ (raw = @+13)
  nonWs ← ¬ws
  starts ← nonWs ∧ ¬ 0 ∾ ¯1 ↓ nonWs
  groups ← (+`starts) × nonWs
  toks ← 1 ↓ groups ⊔ raw
  nums ← ParseNum¨ toks
  n ← 0⊑nums
  cnt ← n × n
  vals ← 1 ↓ nums
  left ← (n‿n) ⥊ cnt ↑ vals
  right ← (n‿n) ⥊ cnt ↑ cnt ↓ vals
  ⟨n, left, right⟩
}

MultiplyMatrices ⇐ {
  ⟨n, left, right⟩ ← 𝕩
  prod ← (<˘left) (+´×)⌜ (<˘⍉right)
  tr ← +´ (↕n) { (𝕨‿𝕨) ⊑ prod }¨ ↕n
  total ← +´ ⥊prod
  mid ← ⌊ n ÷ 2
  c00 ← (0‿0) ⊑ prod
  cmid ← (mid‿mid) ⊑ prod
  clast ← ((n-1)‿(n-1)) ⊑ prod
  ⟨
    "size " ∾ FmtInt n,
    "trace " ∾ FormatFixed6 tr,
    "sum " ∾ FormatFixed6 total,
    "corners " ∾ (FormatFixed6 c00) ∾ " " ∾ (FormatFixed6 cmid) ∾ " " ∾ (FormatFixed6 clast)
  ⟩
}
