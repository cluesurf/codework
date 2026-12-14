#lang typed/racket

(provide double-num)

(: double-num (-> Integer Integer))
(define (double-num x)
  (* x 2))

(module* main racket/base
  (require (submod ".."))
  (displayln (double-num 7)))
