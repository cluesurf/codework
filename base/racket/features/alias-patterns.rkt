#lang racket

(define (inspect-pair pair)
  (match pair
    [(and whole (list x y))
     (list (+ x y) whole)]))

(displayln (inspect-pair '(3 7)))
(displayln (inspect-pair '(0 5)))
