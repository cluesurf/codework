#lang racket

(define final-value
  (let* ([value "42"]
         [value (string->number value)]
         [value (* value 2)])
    value))

(displayln final-value)
