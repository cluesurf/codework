⍝ Execute (⍎) parses and evaluates source strings dynamically at runtime.
expr1 ← '6 × 7'
expr2 ← '10 + 5 × 2'

r1 ← ⍎ expr1   ⍝ 42
r2 ← ⍎ expr2   ⍝ 20
