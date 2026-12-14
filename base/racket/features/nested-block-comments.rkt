#lang racket

(define (active-value)
  #| Outer disabled region
     #| Inner disabled expression: (+ 1 "not-a-number") |#
     Still inside the outer block comment |#
  42)

(displayln (active-value))
