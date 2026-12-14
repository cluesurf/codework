(import (scheme base)
        (scheme write))

(define (compute-scaled a b c)
  (* (+ a b) c))

(display (compute-scaled 3 4 5))
(newline)
(display (compute-scaled 2 6 3))
(newline)
