#lang racket

(define (split-sequence xs)
  (match-define (list-rest head tail) xs)
  (list head tail))

(displayln (split-sequence '(10 20 30 40)))
(displayln (split-sequence '(7)))
