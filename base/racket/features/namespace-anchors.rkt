#lang racket

(define-namespace-anchor math-anchor)

(define (square x)
  (* x x))

(define (eval-in-anchor expr)
  (eval expr (namespace-anchor->namespace math-anchor)))

(displayln (eval-in-anchor '(square 6)))
(displayln (eval-in-anchor '(square 9)))
