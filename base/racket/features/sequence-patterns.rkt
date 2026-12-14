#lang racket

(define (ends-sum xs)
  (match xs
    [(list first middle ... last) (+ first last)]
    [(list only) only]
    [(list) 0]))

(displayln (ends-sum '(10 20 30 5)))
(displayln (ends-sum '(9)))
(displayln (ends-sum '()))
