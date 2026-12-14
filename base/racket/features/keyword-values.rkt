#lang racket

(define config
  (hash '#:host "localhost"
        '#:port 8080))

(displayln (hash-ref config '#:port))
(displayln (eq? '#:port '#:port))
