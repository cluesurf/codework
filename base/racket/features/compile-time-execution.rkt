#lang racket

(require (for-syntax racket/base))

(begin-for-syntax
  (define (ct-factorial n)
    (if (<= n 1)
        1
        (* n (ct-factorial (- n 1))))))

(define-syntax (compile-time-factorial stx)
  (syntax-case stx ()
    [(_ n)
     (datum->syntax stx (ct-factorial (syntax-e #'n)))]))

(define fact-6 (compile-time-factorial 6))
(displayln fact-6)
