⍝ Parallel strand assignment evaluates both right-hand values before writing.
Swap ← {
  (a b) ← ⍵
  (a b) ← b a
  a b
}

result ← Swap 1 2   ⍝ 2 1
