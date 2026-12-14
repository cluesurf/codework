⍝ Dyalog APL control structures close blocks with explicit :End keywords.
∇ label ← ClassifySign n
  :If n > 0
    label ← 'positive'
  :ElseIf n < 0
    label ← 'negative'
  :Else
    label ← 'zero'
  :EndIf
∇

r1 ← ClassifySign 5    ⍝ 'positive'
r2 ← ClassifySign ¯2   ⍝ 'negative'
r3 ← ClassifySign 0    ⍝ 'zero'
