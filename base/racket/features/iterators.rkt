#lang racket

(define (odd-square-sum nums)
  (define odds (sequence-filter odd? (in-list nums)))
  (define squared (sequence-map (lambda (n) (* n n)) odds))
  (for/sum ([v squared]) v))

(displayln (odd-square-sum '(1 2 3 4 5)))
