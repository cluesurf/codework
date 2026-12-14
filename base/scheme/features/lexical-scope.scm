(import (scheme base)
        (scheme write))

(define base 10)

(define (add-base x)
  (+ x base))

(define (call-with-shadowed-base)
  (let ((base 100))
    (add-base 5)))

(display (call-with-shadowed-base))
(newline)
