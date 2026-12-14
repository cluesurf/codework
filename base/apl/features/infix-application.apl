⍝ Every dyadic APL function is invoked natively in infix position.
Divides ← {
  0 = ⍺ | ⍵
}

r1 ← 3 Divides 12   ⍝ 1 (true)
r2 ← 5 Divides 12   ⍝ 0 (false)
