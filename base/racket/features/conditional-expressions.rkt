#lang racket

(define (classify temp)
  (define tier
    (cond
      [(>= temp 30) "hot"]
      [(>= temp 15) "mild"]
      [else "cold"]))
  tier)

(displayln (classify 32))
(displayln (classify 20))
(displayln (classify 5))
