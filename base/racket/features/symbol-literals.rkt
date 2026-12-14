#lang racket

(define left 'ready)
(define right 'ready)
(define paused 'paused)

(displayln (eq? left right))
(displayln (eq? left paused))
