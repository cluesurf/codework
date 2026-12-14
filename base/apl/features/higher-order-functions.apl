⍝ Operators accept functions as operands (⍺⍺) and apply them twice.
ApplyTwice ← {
  ⍺⍺ ⍺⍺ ⍵
}

r1 ← {⍵ + 3} ApplyTwice 4   ⍝ 10
r2 ← {⍵ × 2} ApplyTwice 3   ⍝ 12
