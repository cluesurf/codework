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

CountWords ⇐ {
  raw ← 𝕨
  topN ← 𝕩
  codes ← raw - @
  isUpper ← (codes ≥ 65) ∧ (codes ≤ 90)
  lowered ← codes + 32 × isUpper
  isAlpha ← (lowered ≥ 97) ∧ (lowered ≤ 122)
  0 = +´isAlpha ? ⟨"total 0 unique 0"⟩ ;
  chars ← @ + lowered
  starts ← isAlpha ∧ ¬ 0 ∾ ¯1 ↓ isAlpha
  groups ← (+`starts) × isAlpha
  words ← 1 ↓ groups ⊔ chars
  totalWords ← ≠words
  sorted ← ∧words
  uniq ← ⍷sorted
  counts ← ≠¨ (uniq ⊐ sorted) ⊔ sorted
  ord ← ⍒counts
  uniq ↩ ord ⊏ uniq
  counts ↩ ord ⊏ counts
  limit ← (0 ⌈ topN) ⌊ ≠uniq
  topLines ← (limit ↑ uniq) { 𝕨 ∾ " " ∾ FmtInt 𝕩 }¨ (limit ↑ counts)
  topLines ∾ ⟨"total " ∾ (FmtInt totalWords) ∾ " unique " ∾ (FmtInt ≠uniq)⟩
}
