; Multiplies the given number by two
(define (double-value n)
  (* 2 n)) ; return 2 * n

(run* (q)
  (== q (double-value 21)))
; => (42)
