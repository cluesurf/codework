(import (scheme base)
        (scheme write))

(define (make-adder offset)
  (lambda (value)
    (+ value offset)))

(define add-seven (make-adder 7))
(define add-ten (make-adder 10))

(display (add-seven 5))
(newline)
(display (add-ten 5))
(newline)
