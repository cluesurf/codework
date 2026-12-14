#lang racket

(define (factorial n)
  (if (<= n 1)
      1
      (* n (factorial (- n 1)))))

(displayln (factorial 5))
(displayln (factorial 0))
