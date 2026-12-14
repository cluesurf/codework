; Prefix operator-before-operand evaluation without precedence ambiguity
(define (compute-scaled a b c)
  (* (+ a b) c))

(run* (q)
  (== q (compute-scaled 3 4 5)))
; => (35)
