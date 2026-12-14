#lang racket

(struct point (x y) #:transparent)

(match-define (point x y) (point 3 4))
(match-define (list name score) '("Ada" 42))

(displayln (list x y))
(displayln (list name score))
