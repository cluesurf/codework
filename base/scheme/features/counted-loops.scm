(import (scheme base)
        (scheme write))

(define (sum-squares start stop)
  (do ((i start (+ i 1))
       (total 0 (+ total (* i i))))
      ((> i stop) total)))

(display (sum-squares 1 5))
(newline)
(display (sum-squares 1 3))
(newline)
