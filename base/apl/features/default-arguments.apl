⍝ Dfns assign a default left argument via ⍺ ← default when called monadically.
Greet ← {
  ⍺ ← '!'
  'Hello, ', ⍵, ⍺
}

r1 ← Greet 'Ada'        ⍝ 'Hello, Ada!'
r2 ← '?' Greet 'Ada'    ⍝ 'Hello, Ada?'
