#lang at-exp racket

(define (format-status name unread-count)
  @~a{Hello, @name (@unread-count unread)})

(displayln (format-status "Ada" 3))
