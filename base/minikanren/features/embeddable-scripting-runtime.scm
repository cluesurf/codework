; miniKanren embeds directly into host Scheme or C-hosted VMs (Chibi/Guile)
(define (eval-embedded-query goal-expr)
  (eval `(run 1 (q) ,goal-expr) (interaction-environment)))

; Host invokes isolated relational query and reads back 42
(define result (car (eval-embedded-query '(== q (* 6 7)))))
; => 42
