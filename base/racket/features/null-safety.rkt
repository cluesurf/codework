#lang typed/racket

(: find-city (-> String (Option String)))
(define (find-city code)
  (if (equal? code "BKY") "Berkeley" #f))

(: city-or-unknown (-> String String))
(define (city-or-unknown code)
  (define found (find-city code))
  (if found found "unknown"))

(displayln (city-or-unknown "BKY"))
(displayln (city-or-unknown "ZZZ"))
