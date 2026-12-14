#lang typed/racket

(define numbers '(1 2 3))
(define doubled
  (for/list ([n (in-list numbers)])
    (* n 2)))
(define total (apply + doubled))

(displayln doubled)
(displayln total)
