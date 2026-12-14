#lang racket

(require (for-syntax racket/base))

(define-for-syntax offset 10)
(define offset 1)

(define-syntax (add-compile-offset stx)
  (syntax-case stx ()
    [(_ x)
     #`(+ x #,(datum->syntax stx offset))]))

(displayln (add-compile-offset 5))
(displayln offset)
