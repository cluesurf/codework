(define (make-adder step)
  (lambda (x) (+ x step)))

(define add-five (make-adder 5))

(run* (q)
  (== q (add-five 7)))
; => (12)
