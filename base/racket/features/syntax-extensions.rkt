#lang racket

(require (for-syntax racket/base syntax/parse))

(define-syntax (repeat stx)
  (syntax-parse stx
    #:datum-literals (times do)
    [(_ count:expr times do body:expr ...)
     #'(for ([_ (in-range count)])
         body ...)]))

(define total 0)
(repeat 3 times do (set! total (+ total 1)))
(displayln total)

(define zero-total 0)
(repeat 0 times do (set! zero-total (+ zero-total 1)))
(displayln zero-total)
