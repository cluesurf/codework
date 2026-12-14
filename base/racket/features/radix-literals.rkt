#lang racket

(define binary-42 #b101010)
(define octal-42 #o52)
(define hex-42 #x2A)

(displayln (list binary-42 octal-42 hex-42))
(displayln (= binary-42 octal-42 hex-42 42))
