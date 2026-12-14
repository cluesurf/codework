⍝ Single-quoted character literals expose Unicode scalar values
letter ← 'A'
omega ← 'Ω'

codes ← [(•codepoint letter) (•codepoint omega)]
•print codes  ⍝ [65 937]
