#lang racket

; Compute twice the given integer.
(define (double-value n)
  (* n 2)) ; multiply input by 2

(displayln (double-value 6))
(displayln (double-value -3))
