#lang racket

(define (compute-net-total gross-amount discount-amount)
  (- gross-amount discount-amount))

(displayln (compute-net-total 100 15))
(displayln (compute-net-total 40 0))
