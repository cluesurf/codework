⍝ ⎕SIGNAL raises an exception caught by an enclosing :Trap block.
∇ n ← ParsePositive text
  n ← ⍎ text
  :If n ≤ 0
    ⎕SIGNAL 501
  :EndIf
∇

∇ result ← SafePositive text
  :Trap 501 6 11
    result ← ParsePositive text
  :Else
    result ← 0
  :EndTrap
∇

r1 ← SafePositive '12'   ⍝ 12
r2 ← SafePositive '¯4'   ⍝ 0
