⍝ :For with :In iterates directly over elements of a nested collection.
∇ total ← TotalChars words ;word
  total ← 0
  :For word :In words
    total +← ≢ word
  :EndFor
∇

r1 ← TotalChars 'ant' 'bear' 'cat'   ⍝ 10
r2 ← TotalChars ⍬                    ⍝ 0
