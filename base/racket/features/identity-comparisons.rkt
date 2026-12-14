#lang racket

(struct node (value) #:transparent)

(define first-node (node 1))
(define second-node (node 1))
(define same-node first-node)

(displayln (equal? first-node second-node))
(displayln (eq? first-node same-node))
(displayln (eq? first-node second-node))
