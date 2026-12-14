; Logic variable bindings in miniKanren are immutable within a branch
(define base 10)
(define next (+ base 5))

; Explicit host mutation is isolated when needed
(define counter 0)
(set! counter (+ counter 1))
(set! counter (+ counter 1))

(run* (q)
  (== q (list base next counter)))
; => ((10 15 2))
