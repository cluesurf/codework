#lang racket

(define-syntax-rule (swap! a b)
  (let ([temp a])
    (set! a b)
    (set! b temp)))

(define temp 1)
(define other 2)
(swap! temp other)
(displayln (list temp other))
