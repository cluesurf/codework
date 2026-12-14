(import (scheme base)
        (scheme write))

(define (sum-to n total)
  (if (<= n 0)
      total
      (sum-to (- n 1) (+ total n))))

(display (sum-to 100000 0))
(newline)
