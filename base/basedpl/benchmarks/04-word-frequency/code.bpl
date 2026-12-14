⍝ 04-word-frequency in BasedPL (vectorized ASCII masking and keyed grouping)

IsAsciiLetter ← {
  codes ← ⍵
  ((codes ≥ 65ₓ) ∧ (codes ≤ 90ₓ)) ∨ ((codes ≥ 97ₓ) ∧ (codes ≤ 122ₓ))
}

ToAsciiLower ← {
  codes ← ⍵
  upper ← (codes ≥ 65ₓ) ∧ (codes ≤ 90ₓ)
  codes + 32ₓ × upper
}

CountWordFrequencies ← {
  bytes ← ⍺
  top_count ← ⍵
  mask ← IsAsciiLetter bytes
  lowered ← ToAsciiLower bytes

  starts ← mask ∧ ~ (0ₓ , ¯1 ↓ mask)
  groups ← (+\ starts) × mask
  word_count ← +/ starts
  word_count = 0ₓ : [[] 0ₓ 0ₓ]

  words ← { •bytes_to_str (⍸ groups = ⍵) ⌷ lowered }¨ (1ₓ + ι word_count)
  unique_words ← ∪ words
  counts ← { +/ words ≡¨ ⊂ ⍵ }¨ unique_words

  lex_order ← ⍋ unique_words
  u_lex ← lex_order ⌷ unique_words
  c_lex ← lex_order ⌷ counts

  freq_order ← ⍒ c_lex
  u_sorted ← freq_order ⌷ u_lex
  c_sorted ← freq_order ⌷ c_lex

  limit ← 0ₓ ⌈ (top_count ⌊ ≢ u_sorted)
  selected ← { [(⍵ ⌷ u_sorted) (⍵ ⌷ c_sorted)] }¨ ι limit
  [selected word_count (≢ u_sorted)]
}
