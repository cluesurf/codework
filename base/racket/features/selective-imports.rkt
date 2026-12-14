#lang racket

(module stats racket/base
  (provide stat-min stat-max stat-abs)
  (define (stat-min a b) (if (< a b) a b))
  (define (stat-max a b) (if (> a b) a b))
  (define (stat-abs x) (if (< x 0) (- x) x)))

(require (only-in (submod "." stats) stat-min stat-max))

(displayln (stat-min 3 7))
(displayln (stat-max 3 7))
; Referencing stat-abs here triggers a compile-time unbound identifier error.
