#lang racket

(require (for-syntax racket/base racket/syntax syntax/parse))

(define-syntax (define-with-getters stx)
  (syntax-parse stx
    [(_ name:id (field:id ...))
     (with-syntax ([(getter ...)
                    (for/list ([f (in-list (syntax->list #'(field ...)))])
                      (format-id #'name "~a-get-~a" #'name f))]
                   [(accessor ...)
                    (for/list ([f (in-list (syntax->list #'(field ...)))])
                      (format-id #'name "~a-~a" #'name f))])
       #'(begin
           (struct name (field ...) #:transparent)
           (define (getter instance) (accessor instance)) ...))]))

(define-with-getters point (x y))
(define p (point 3 8))
(displayln (list (point-get-x p) (point-get-y p)))
