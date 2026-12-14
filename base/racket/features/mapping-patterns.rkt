#lang racket

(define (handle-event event)
  (match event
    [(hash "type" "click" "x" x) x]
    [_ -1]))

(displayln (handle-event (hash "type" "click" "x" 42 "y" 9)))
(displayln (handle-event (hash "type" "hover" "x" 10)))
