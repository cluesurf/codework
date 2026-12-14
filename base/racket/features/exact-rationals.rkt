#lang racket

(define rational-sum (+ 1/3 1/6))
(define rational-product (* 2/3 9/4))

(displayln rational-sum)
(displayln rational-product)
(displayln (and (exact? rational-sum) (exact? rational-product)))
