#lang racket

(define form '(+ 2 3))
(define operator (car form))
(define transformed (cons '* (cdr form)))
(define evaluated (eval transformed (make-base-namespace)))

(displayln operator)
(displayln transformed)
(displayln evaluated)
