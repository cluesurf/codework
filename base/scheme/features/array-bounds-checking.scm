(import (scheme base)
        (scheme write))

(define (read-at numbers index)
  (vector-ref numbers index))

(define numbers #(10 20 30))

(display (read-at numbers 2))
(newline)
(display
  (guard (condition
          (else "bounds error"))
    (read-at numbers 5)))
(newline)
