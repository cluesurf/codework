#lang racket

(define (sum-spawned-products)
  (define parent (current-thread))
  (thread (lambda () (thread-send parent (* 6 7))))
  (thread (lambda () (thread-send parent (* 3 5))))
  (+ (thread-receive) (thread-receive)))

(displayln (sum-spawned-products))
