; Expressions are ordinary lists manipulable with car/cdr/cons
(define expr '(+ 2 3))
(define op (car expr))
(define transformed (cons '* (cdr expr)))

(run* (q)
  (== q (list op transformed (eval transformed (interaction-environment)))))
; => ((+ (* 2 3) 6))
