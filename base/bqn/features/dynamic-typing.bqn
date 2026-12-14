# Runtime values carry type tags so one binding can hold numbers then text
DynamicSequence ← { 𝕤
  slot ← 10
  sum  ← slot + 5
  slot ↩ "ten"
  len  ← ≠ slot
  ⟨sum, len⟩
}

DynamicSequence @   # ⟨15, 3⟩
