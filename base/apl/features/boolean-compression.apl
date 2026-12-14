⍝ Compress (/) keeps elements aligned with 1 entries in a boolean mask.
values ← 10 20 30 40 50
mask ← 1 0 1 0 1

kept ← mask / values    ⍝ 10 30 50
empty ← 0 0 0 / 1 2 3   ⍝ ⍬
