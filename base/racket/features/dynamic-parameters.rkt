#lang racket

(define current-tax (make-parameter 5))

(define (apply-tax price)
  (+ price (current-tax)))

(define before (apply-tax 100))
(define during
  (parameterize ([current-tax 12])
    (apply-tax 100)))
(define after (apply-tax 100))

(displayln (list before during after))
