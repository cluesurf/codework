#lang racket

(module math-internal racket/base
  (provide clamp)
  (define (clamp x lo hi)
    (min (max x lo) hi)))

(module prelude racket/base
  (require (submod ".." math-internal))
  (provide clamp))

(require (submod "." prelude))

(displayln (clamp 15 0 10))
(displayln (clamp -2 0 10))
