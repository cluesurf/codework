# Do loop (⍢) executes tail-state transitions in a flat O(1)-stack loop across 100,000 steps.
SumTo ← |2.1 ◌ ⍢(⊃(-1|+)|>0 .)

Small ← SumTo 10 0
Large ← SumTo 100000 0

⍤ "sum 1..10 should be 55" =55 Small
⍤ "sum 1..100000 should be 5000050000" =5000050000 Large
&p [Small Large]
