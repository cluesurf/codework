⍝ Unicode Greek letters act as ordinary identifiers alongside APL glyphs.
CircleArea ← {
  π ← 3.14159
  δ ← ⍵ × ⍵
  π × δ
}

r1 ← CircleArea 2   ⍝ 12.56636
r2 ← CircleArea 1   ⍝ 3.14159
