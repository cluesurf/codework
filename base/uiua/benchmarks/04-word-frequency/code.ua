CountWords ← (
  raw ← .
  topN ← ∶
  codes ← - @\0 raw
  isUpper ← × (≥65 codes) (≤90 codes)
  lowered ← + codes ×32 isUpper
  isAlpha ← × (≥97 lowered) (≤122 lowered)
  chars ← + @\0 lowered
  ⨬(
    words ← ⊜□ isAlpha chars
    totalWords ← ⧻ words
    sorted ← ⊏ ⍏ words words
    uniq ← ◴ sorted
    counts ← ⊕⧻ ⊗ uniq sorted
    ord ← ⍖ counts
    uniq ← ⊏ ord uniq
    counts ← ⊏ ord counts
    limit ← ↧ (↥0 topN) ⧻ uniq
    topLines ← ≡(□ $"_ _" ⊔ ⊙.) ↙ limit uniq ↙ limit counts
    summary ← □ $"total _ unique _" totalWords ⧻ uniq
    ⊂ topLines summary
  | [□ "total 0 unique 0"]
  ) =0 /+ isAlpha
)
