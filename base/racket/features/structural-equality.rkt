#lang racket

(struct node (label values) #:transparent)

(define first-node (node "a" (list 1 2)))
(define second-node (node "a" (list 1 2)))
(define other-node (node "a" (list 1 3)))

(displayln (equal? first-node second-node))
(displayln (equal? first-node other-node))
