#lang racket

(define/contract (abs-val x)
  (->i ([x exact-integer?])
       [result () exact-integer?]
       #:post (x result)
       (and (>= result 0)
            (or (= result x) (= result (- x)))))
  (if (< x 0) (- x) x))

(displayln (abs-val -7))
(displayln (abs-val 4))
