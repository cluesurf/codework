#lang racket

(define exact-half #e0.5)
(define inexact-three #i3)
(define exact-sum (+ #e0.1 #e0.2))

(displayln (list (exact? exact-half) exact-half))
(displayln (list (exact? inexact-three) inexact-three))
(displayln exact-sum)
