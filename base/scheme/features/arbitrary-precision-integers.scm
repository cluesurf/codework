(import (scheme base)
        (scheme write))

(define (factorial n)
  (let loop ((current n) (product 1))
    (if (<= current 1)
        product
        (loop (- current 1) (* product current)))))

(display (expt 2 100))
(newline)
(display (factorial 30))
(newline)
