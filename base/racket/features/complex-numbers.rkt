#lang racket

(define first-num 3+4i)
(define second-num 1-2i)

(displayln (+ first-num second-num))
(displayln (* first-num second-num))
(displayln (exact->inexact (magnitude first-num)))
