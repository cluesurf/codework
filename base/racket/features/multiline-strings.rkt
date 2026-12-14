#lang racket

(define address "Line 1
Line 2")

(define lines (string-split address "\n"))
(displayln lines)
(displayln (length lines))
