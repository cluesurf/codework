⍝ Conditional dfn yields a value directly into an immutable binding
parity_label ← {
  0ₓ = 2ₓ | ⍵ : "even"
  "odd"
}

label ← parity_label 14ₓ
•print label  ⍝ "even"
