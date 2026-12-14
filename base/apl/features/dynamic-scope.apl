⍝ Traditional ∇ functions resolve non-localized names dynamically via caller frames.
scale ← 2

∇ r ← Scaled value
  r ← value × scale
∇

∇ r ← WithScaleTen value ;scale
  scale ← 10
  r ← Scaled value
∇

topLevel ← Scaled 4        ⍝ 8
rebound ← WithScaleTen 4   ⍝ 40
