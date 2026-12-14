(import (scheme base)
        (scheme write))

(define (classify temperature)
  (let ((tier (cond
                ((>= temperature 30) "hot")
                ((>= temperature 15) "mild")
                (else "cold"))))
    tier))

(display (classify 32))
(newline)
(display (classify 20))
(newline)
(display (classify 5))
(newline)
