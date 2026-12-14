#lang racket

(define counter (make-thread-cell 0))

(define (increment-in-thread times)
  (define result (box 0))
  (define worker
    (thread
     (lambda ()
       (for ([_ (in-range times)])
         (thread-cell-set! counter (+ (thread-cell-ref counter) 1)))
       (set-box! result (thread-cell-ref counter)))))
  (thread-wait worker)
  (unbox result))

(define thread-a (increment-in-thread 3))
(define thread-b (increment-in-thread 7))
(displayln (list thread-a thread-b (thread-cell-ref counter)))
