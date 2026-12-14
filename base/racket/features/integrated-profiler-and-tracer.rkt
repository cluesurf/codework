#lang racket

;; Also runnable from the CLI via:
;;   raco profile integrated-profiler-and-tracer.rkt

(require profile)

(define (fib n)
  (if (< n 2)
      n
      (+ (fib (- n 1)) (fib (- n 2)))))

(profile-thunk
 (lambda () (fib 30))
 #:delay 0.005)
