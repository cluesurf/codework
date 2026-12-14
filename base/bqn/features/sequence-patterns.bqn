# Match empty, singleton, and edge-plus-middle sequences via block headers
EndsSum ← {
  𝕊 ⟨⟩: 0 ;
  𝕊 ⟨only⟩: only ;
  𝕊 xs:
    first  ← ⊑ xs
    middle ← 1 ↓ ¯1 ↓ xs
    last   ← ¯1 ⊑ xs
    first + last
}

⟨EndsSum ⟨10, 20, 30, 5⟩, EndsSum ⟨9⟩, EndsSum ⟨⟩⟩   # ⟨15, 9, 0⟩
