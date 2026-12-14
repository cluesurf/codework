(import (scheme base)
        (scheme write))

(define (sum-active)
  (+ 1
     #;(+ 100 200)
     2))

(display (sum-active))
(newline)
