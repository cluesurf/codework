# Spawn launches concurrent OS threads and wait joins each handle deterministically.
ThreadedSum ← |2.1 + ∩wait ∩(spawn(/+))

Total ← ThreadedSum [1 2 3] [4 5 6]
⍤ "expected 21" =21 Total
&p Total
