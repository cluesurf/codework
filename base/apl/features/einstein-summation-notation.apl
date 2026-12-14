⍝ Workaround: map Einstein index contractions onto inner product and diagonal transpose.
Einsum ← {
  ⎕IO ← 1
  spec ← ⍺
  spec ≡ 'ij,jk->ik' : (⊃⍵) +.× (⊃1↓⍵)
  spec ≡ 'ii->' : +/ 1 1 ⍉ ⍵
  ⎕SIGNAL 11
}

A ← 2 2 ⍴ 1 2 3 4
B ← 2 2 ⍴ 5 6 7 8

prod ← 'ij,jk->ik' Einsum A B   ⍝ 2 2 ⍴ 19 22 43 50
trace ← 'ii->' Einsum A         ⍝ 5
