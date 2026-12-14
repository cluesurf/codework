(import (scheme base)
        (scheme write))

; Doubles an integer input and returns the scaled value.
(define (double-value n)
  (* 2 n)) ; multiply input by 2

(display (double-value 6))
(newline)
(display (double-value -3))
(newline)
