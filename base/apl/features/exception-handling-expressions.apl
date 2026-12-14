⍝ Dfn error guards (0::) evaluate as a single try-catch expression.
ParseOrDefault ← {
  0 :: ⍺
  ⍎ ⍵
}

r1 ← 0 ParseOrDefault '42'    ⍝ 42
r2 ← 0 ParseOrDefault 'bad'   ⍝ 0
