#lang racket/base

;; Run source directly via the interpreter with no compile step:
;;   racket source-interpretation.rkt

(define (greeting name)
  (format "Hello, ~a!" name))

(displayln (greeting "Ada"))
