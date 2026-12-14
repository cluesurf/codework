#lang racket

(define badge "\u03BB \U0001F680")

(displayln badge)
(displayln (map char->integer (string->list badge)))
