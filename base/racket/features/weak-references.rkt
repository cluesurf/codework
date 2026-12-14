#lang racket

(struct node (label) #:transparent)

(define strong-ref (box (node "cache")))
(define weak-node (make-weak-box (unbox strong-ref)))

(displayln (weak-box-value weak-node))
(set-box! strong-ref #f)
(collect-garbage)
(collect-garbage)
(displayln (weak-box-value weak-node))
