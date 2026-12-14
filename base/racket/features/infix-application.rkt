#lang racket

(define (divides a b)
  (zero? (modulo b a)))

(displayln (3 . divides . 12))
(displayln (5 . divides . 12))
