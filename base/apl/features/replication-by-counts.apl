⍝ Replicate (/) repeats each element by its aligned count and drops zeros.
counts ← 2 0 3
letters ← counts / 'a' 'b' 'c'   ⍝ 'aaccc'

numbers ← 1 2 / 5 9              ⍝ 5 9 9
ok ← (letters ≡ 'aaccc') ∧ (numbers ≡ 5 9 9)
