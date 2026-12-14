⍝ Monadic derived functions apply in prefix position before their operand list.
Add ← +/
Mul ← ×/

ComputeScaled ← {
  (a b c) ← ⍵
  Mul (Add a b), c
}

r1 ← ComputeScaled 3 4 5   ⍝ 35
r2 ← ComputeScaled 2 6 3   ⍝ 24
