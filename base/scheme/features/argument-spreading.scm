(import (scheme base)
        (scheme write))

(define (sum-three first second third)
  (+ first second third))

(define numbers '(4 5 6))

(display (apply sum-three numbers))
(newline)
(display (apply sum-three '(10 -3 2)))
(newline)
