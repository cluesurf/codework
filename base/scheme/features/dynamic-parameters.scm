(import (scheme base)
        (scheme write))

(define current-tax (make-parameter 5))

(define (apply-tax price)
  (+ price (current-tax)))

(display (apply-tax 100))
(newline)
(parameterize ((current-tax 12))
  (display (apply-tax 100))
  (newline))
(display (apply-tax 100))
(newline)
