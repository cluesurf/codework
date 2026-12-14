⍝ APL arrays share backing buffers on assignment and copy lazily on write.
⎕IO ← 0
original ← 10 20 30
copy ← original
copy[0] ← 99

unchanged ← original ≡ 10 20 30   ⍝ 1
mutated ← copy ≡ 99 20 30         ⍝ 1
