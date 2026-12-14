#lang racket

(define is-ready #t)
(define has-error #f)

(displayln (and is-ready (not has-error)))
(displayln (or (not is-ready) has-error))
(displayln (or #f (> 3 5)))
(displayln (list (boolean? is-ready) (boolean? 1)))
