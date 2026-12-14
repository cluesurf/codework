#lang racket

(define ((multiply a) b)
  (* a b))

(define double (multiply 2))
(displayln (double 9))
