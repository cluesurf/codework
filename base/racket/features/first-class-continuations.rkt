#lang racket

(define aborted
  (+ 10 (call/cc (lambda (k) (+ (k 5) 100)))))

(define normal
  (+ 10 (call/cc (lambda (_k) (+ 2 3)))))

(displayln aborted)
(displayln normal)
