code ← •Import "code.bqn"

ParseInt ← {
  0 = ≠𝕩 ? 0 ;
  '-' = 0⊑𝕩 ? - 𝕊 1 ↓ 𝕩 ;
  digits ← 𝕩 - '0'
  +´ digits × 10⋆⌽↕≠digits
}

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
  }
  𝕊 @
} @

limit ← { 0 < ≠pos ? ParseInt 0⊑pos ; 1000000 }
res ← ⟨0, 0, 0⟩
k ← 0
{ k < iters ? res ↩ code.SievePrimes limit ⋄ k ↩ k + 1 ⋄ 𝕊 @ ; @ } @
•Out (FmtInt 0⊑res) ∾ " " ∾ (FmtInt 1⊑res) ∾ " " ∾ (FmtInt 2⊑res)
