⍝ Dyalog's isolate library runs independent array iterations concurrently.
ParallelSquare ← {
  0 = ≢ ⍵ : ⍬
  workers ← ⎕SE.Dyalog.Isolate.New¨ ≢ ⍵
  workers.{⍵ × ⍵}¨ ⍵
}

r1 ← ParallelSquare 1 2 3 4 5 6   ⍝ 1 4 9 16 25 36
r2 ← ParallelSquare ⍬             ⍝ ⍬
