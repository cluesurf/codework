(import (scheme base)
        (scheme write))

(define (apply-twice procedure value)
  (procedure (procedure value)))

(display (apply-twice (lambda (x) (+ x 3)) 4))
(newline)
(display (apply-twice (lambda (x) (* x 2)) 3))
(newline)
