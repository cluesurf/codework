(import (scheme base)
        (scheme inexact)
        (scheme write))

(define (hypotenuse width height)
  (define (square value)
    (* value value))
  (sqrt (+ (square width) (square height))))

(display (hypotenuse 3.0 4.0))
(newline)
(display (hypotenuse 5.0 12.0))
(newline)
