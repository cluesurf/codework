# Generate a stepped numeric progression with Range (↕) and sum with +´
SumEvenRange ← {
  ⟨start, stop, step⟩ ← 𝕩
  count  ← 1 + ⌊ (stop - start) ÷ step
  values ← start + step × ↕ count
  +´ values
}

SumEvenRange ⟨2, 10, 2⟩   # 2 + 4 + 6 + 8 + 10 = 30
