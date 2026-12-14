(import (scheme base)
        (scheme write))

(define (halvings n)
  (do ((current n (quotient current 2))
       (steps 0 (+ steps 1)))
      ((<= current 1) steps)))

(display (halvings 16))
(newline)
(display (halvings 1))
(newline)
