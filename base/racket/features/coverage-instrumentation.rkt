#lang racket

;; Measure line and branch coverage with `raco cover`:
;;   raco pkg install cover
;;   raco cover -b coverage-instrumentation.rkt

(provide classify)

(define (classify n)
  (if (> n 0)
      "positive"
      "non-positive"))

(module+ test
  (require rackunit)
  (check-equal? (classify 5) "positive"))
