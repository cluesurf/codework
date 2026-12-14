#lang typed/racket

(struct empty-list () #:transparent)
(struct cons-cell ([head : Integer] [tail : IntList]) #:transparent)
(define-type IntList (U empty-list cons-cell))

(: sum-list (-> IntList Integer))
(define (sum-list items)
  (match items
    [(empty-list) 0]
    [(cons-cell head tail) (+ head (sum-list tail))]))

(define sample (cons-cell 1 (cons-cell 2 (cons-cell 3 (empty-list)))))
(displayln (sum-list sample))
(displayln (sum-list (empty-list)))
