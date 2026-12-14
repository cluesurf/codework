#lang racket

(define (threaded-sum left right)
  (define slots (make-vector 2 0))
  (define t1 (thread (lambda () (vector-set! slots 0 (apply + left)))))
  (define t2 (thread (lambda () (vector-set! slots 1 (apply + right)))))
  (thread-wait t1)
  (thread-wait t2)
  (+ (vector-ref slots 0) (vector-ref slots 1)))

(displayln (threaded-sum '(1 2 3) '(4 5 6)))
