(import (scheme base)
        (scheme write))

(define (make-adder step)
  (lambda (value) (+ value step)))

(define add-five (make-adder 5))

(display (add-five 7))
(newline)
(display ((make-adder 10) 3))
(newline)
