; Interactive session: hy
; => (setv x 21)
; => (* x 2)
; 42
(import hy)

(setv repl (hy.REPL))
(.runsource repl "(setv x 21)")
(.runsource repl "(* x 2)")
