⍝ Inline dfn guards evaluate directly to the selected string value.
Classify ← {
  tier ← {⍵ ≥ 30 : 'hot' ⋄ ⍵ ≥ 15 : 'mild' ⋄ 'cold'} ⍵
  tier
}

r1 ← Classify 32   ⍝ 'hot'
r2 ← Classify 20   ⍝ 'mild'
r3 ← Classify 5    ⍝ 'cold'
