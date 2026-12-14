#lang typed/racket

(: first-or-default (All (T) (-> (Listof T) T T)))
(define (first-or-default items fallback)
  (if (null? items)
      fallback
      (car items)))

(displayln (first-or-default '(10 20) 0))
(displayln (first-or-default '() "none"))
