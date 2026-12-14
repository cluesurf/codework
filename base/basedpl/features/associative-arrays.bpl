⍝ Keyed axis array indexed and updated by string keys
scores ← ["player":"ada" "lin" "sam"]:[95ₓ 88ₓ 91ₓ]
scores.["lin"] ← 92ₓ

•print ("lin" ⌷ scores)  ⍝ 92
