⍝ Spawn (&) runs tasks on concurrent threads and ⎕TSYNC joins them.
∇ total ← ThreadedSum pair ;left;right;slots;t1;t2
  ⎕IO ← 1
  (left right) ← pair
  slots ← 0 0
  t1 ← {slots[1] ← +/ ⍵}& left
  t2 ← {slots[2] ← +/ ⍵}& right
  ⎕TSYNC t1 t2
  total ← +/ slots
∇

result ← ThreadedSum (1 2 3) (4 5 6)   ⍝ 21
