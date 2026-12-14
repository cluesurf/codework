#lang racket

(module typed-math typed/racket
  (provide double-count)
  (: double-count (-> Integer Integer))
  (define (double-count n)
    (* n 2)))

(require (submod "." typed-math))

(define (load-raw flag)
  (if flag 21 "bad"))

(displayln (double-count (load-raw #t)))
(with-handlers ([exn:fail:contract? (lambda (e) (displayln (exn-message e)))])
  (double-count (load-raw #f)))
