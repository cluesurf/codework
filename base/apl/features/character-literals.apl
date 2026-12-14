⍝ Single-character literals are rank-0 scalars distinct from 1-element strings.
letter ← 'A'
omega ← 'Ω'

codeLetter ← ⎕UCS letter   ⍝ 65
codeOmega ← ⎕UCS omega     ⍝ 937
