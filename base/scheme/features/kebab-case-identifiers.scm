(import (scheme base)
        (scheme write))

(define (compute-net-total gross-amount discount-amount)
  (- gross-amount discount-amount))

(display (compute-net-total 100 15))
(newline)
(display (compute-net-total 40 0))
(newline)
