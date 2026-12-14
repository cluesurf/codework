code ← •Import "code.bqn"

ParseInt ← {
  digits ← 𝕩 - '0'
  +´ digits × 10⋆⌽↕≠digits
}

args ← •args
iters ← 1
i ← 0
{
  i ≥ ≠args ? @ ;
  {
    ((i⊑args) ≡ "--iterations") ∧ ((i+1) < ≠args) ?
    iters ↩ 1 ⌈ ParseInt (i+1)⊑args
    i ↩ i + 2
  ;
    i ↩ i + 1
  } @
  𝕊 @
} @

msg ← ""
k ← 0
{ k < iters ? msg ↩ code.Greet @ ⋄ k ↩ k + 1 ⋄ 𝕊 @ ; @ } @
•Out msg
