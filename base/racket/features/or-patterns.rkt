#lang racket

(define (weekend? day)
  (match day
    [(or "Sat" "Sun") #t]
    [_ #f]))

(displayln (weekend? "Sat"))
(displayln (weekend? "Sun"))
(displayln (weekend? "Mon"))
