; Interactive miniKanren REPL session persists bindings across prompts
; > (define x 21)
; > (run* (q) (== q (* x 2)))
; (42)
(define x 21)
(run* (q)
  (== q (* x 2)))
