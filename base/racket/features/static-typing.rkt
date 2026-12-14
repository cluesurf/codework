#lang typed/racket

(: line-total (-> Integer Integer Integer))
(define (line-total unit-price quantity)
  (* unit-price quantity))

(displayln (line-total 15 3))
