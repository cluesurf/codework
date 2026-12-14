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

maxDepth ← { 0 < ≠pos ? ParseInt 0⊑pos ; 14 } @
lines ← ⟨⟩
k ← 0
{ k < iters ? lines ↩ code.RunBinaryTrees maxDepth ⋄ k ↩ k + 1 ⋄ 𝕊 @ ; @ } @
•Out¨ lines
