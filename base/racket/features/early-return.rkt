#lang racket

(define (first-even nums)
  (let/ec return
    (for ([n (in-list nums)])
      (when (even? n)
        (return n)))
    -1))

(displayln (first-even '(1 3 8 10)))
(displayln (first-even '(1 3 5)))
