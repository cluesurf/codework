⍝ Workaround: :Select with :Case and :CaseList branches structurally over ranges.
∇ grade ← ClassifyScore score
  ⎕IO ← 1
  :Select score
  :Case 100
    grade ← 'perfect'
  :CaseList 79 + ⍳ 20
    grade ← 'strong'
  :CaseList 59 + ⍳ 20
    grade ← 'passing'
  :Else
    grade ← 'retry'
  :EndSelect
∇

r1 ← ClassifyScore 100   ⍝ 'perfect'
r2 ← ClassifyScore 88    ⍝ 'strong'
r3 ← ClassifyScore 65    ⍝ 'passing'
r4 ← ClassifyScore 42    ⍝ 'retry'
