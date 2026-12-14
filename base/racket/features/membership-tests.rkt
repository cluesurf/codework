#lang racket

(define allowed-roles '("admin" "editor" "viewer"))

(define (allowed-role? role)
  (and (member role allowed-roles) #t))

(displayln (allowed-role? "editor"))
(displayln (allowed-role? "guest"))
