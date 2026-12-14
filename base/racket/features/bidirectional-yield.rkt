#lang racket

(require racket/generator)

(define (make-running-total start)
  (generator ()
    (let loop ([total start])
      (define delta (yield total))
      (loop (+ total delta)))))

(define total-a (make-running-total 10))
(displayln (list (total-a) (total-a 5) (total-a 3)))

(define total-b (make-running-total 0))
(displayln (list (total-b) (total-b -2) (total-b 7)))
