⍝ Statement-level :If / :ElseIf / :Else executes exactly one branch.
∇ out ← log RecordSign n
  out ← log
  :If n > 0
    out ,← ⊂'pos'
  :ElseIf n = 0
    out ,← ⊂'zero'
  :Else
    out ,← ⊂'neg'
  :EndIf
∇

r1 ← ⍬ RecordSign 4    ⍝ ('pos')
r2 ← ⍬ RecordSign 0    ⍝ ('zero')
r3 ← ⍬ RecordSign ¯9   ⍝ ('neg')
