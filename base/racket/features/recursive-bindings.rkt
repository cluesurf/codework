#lang racket

(define (compute-factorial n)
  (letrec ([factorial
            (lambda (k)
              (if (<= k 1)
                  1
                  (* k (factorial (- k 1)))))])
    (factorial n)))

(displayln (compute-factorial 5))
(displayln (compute-factorial 0))
