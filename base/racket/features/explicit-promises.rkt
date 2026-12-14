#lang racket

(define run-count 0)

(define deferred-total
  (delay
    (set! run-count (+ run-count 1))
    (* 7 6)))

(define before-count run-count)
(define first-value (force deferred-total))
(define after-first run-count)
(define second-value (force deferred-total))
(displayln (list before-count first-value after-first second-value run-count))
