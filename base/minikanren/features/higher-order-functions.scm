(define (apply-twice fn value)
  (fn (fn value)))

(run* (q)
  (== q (apply-twice (lambda (x) (+ x 3)) 4)))
; => (10)
