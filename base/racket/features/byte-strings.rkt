#lang racket

(define magic #"PNG\x0A")

(displayln (bytes->list magic))
(displayln (bytes-length magic))
