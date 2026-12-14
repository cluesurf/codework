⍝ Curly-brace dfns delimit lexical blocks and nested guard checks.
Clamp ← {
  (value low high) ← ⍵
  {
    ⍵ < low : low
    ⍵ > high : high
    ⍵
  } value
}

r1 ← Clamp 15 0 10   ⍝ 10
r2 ← Clamp ¯3 0 10   ⍝ 0
r3 ← Clamp 7 0 10    ⍝ 7
