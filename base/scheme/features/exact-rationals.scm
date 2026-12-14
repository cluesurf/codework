(import (scheme base)
        (scheme write))

(define sum (+ 1/3 1/6))
(define product (* 2/3 9/4))

(display sum)
(newline)
(display product)
(newline)
(display (list (numerator sum) (denominator sum)))
(newline)
