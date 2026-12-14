#lang racket

(define (leaf)
  (continuation-mark-set->list (current-continuation-marks) 'trace-id))

(define (inner)
  (with-continuation-mark 'trace-id "step-2"
    (leaf)))

(define (non-tail-call)
  (with-continuation-mark 'trace-id "req-1"
    (first (list (inner)))))

(define (tail-call)
  (with-continuation-mark 'trace-id "req-1"
    (inner)))

(displayln (non-tail-call))
(displayln (tail-call))
