⍝ Return an anonymous dfn closure capturing its lexical parameter
make_adder ← {
  step ← ⍵
  { ⍵ + step }
}

add_five ← make_adder 5ₓ
•print add_five 7ₓ  ⍝ 12
