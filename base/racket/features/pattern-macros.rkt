#lang racket

(define-syntax unless-rule
  (syntax-rules ()
    [(_ condition body ...)
     (if (not condition)
         (begin body ...)
         (void))]))

(define total 0)
(unless-rule #f (set! total 99))
(unless-rule #t (set! total 0))
(displayln total)
