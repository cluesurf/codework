⍝ Guarded dfn expressions yield values directly into a binding.
Parity ← {
  label ← {0 = 2 | ⍵ : 'even' ⋄ 'odd'} ⍵
  label
}

r1 ← Parity 4   ⍝ 'even'
r2 ← Parity 7   ⍝ 'odd'
