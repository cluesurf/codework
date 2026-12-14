#lang racket

(define (add-one x) (+ x 1))
(define (square x) (* x x))

(define (apply-all functions value)
  (foldl (lambda (fn acc) (fn acc)) value functions))

(displayln (apply-all (list add-one square) 3))
