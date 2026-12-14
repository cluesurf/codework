code ← •Import "code.bqn"

ParseInt ← {
  digits ← 𝕩 - '0'
  +´ digits × 10⋆⌽↕≠digits
}

args ← •args
pos ← ⟨⟩
iters ← 1
i ← 0
{
  i ≥ ≠args ? @ ;
  {
    ((i⊑args) ≡ "--iterations") ∧ ((i+1) < ≠args) ?
    iters ↩ 1 ⌈ ParseInt (i+1)⊑args
    i ↩ i + 2
  ;
    pos ↩ pos ∾ ⟨i⊑args⟩
    i ↩ i + 1
  } @
  𝕊 @
} @

inputPath ← 0⊑pos
topN ← { 1 < ≠pos ? ParseInt 1⊑pos ; 10 } @
raw ← •FBytes inputPath
lines ← ⟨⟩
k ← 0
{ k < iters ? lines ↩ raw code.CountWords topN ⋄ k ↩ k + 1 ⋄ 𝕊 @ ; @ } @
•Out¨ lines
