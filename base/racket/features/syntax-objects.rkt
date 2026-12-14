#lang racket

(require (for-syntax racket/base))

(define-syntax (capture-safe stx)
  (syntax-case stx ()
    [(_ expr)
     #'(let ([scratch 100])
         expr)]))

(define result
  (let ([scratch 7])
    (capture-safe (+ scratch 1))))

(displayln result)
