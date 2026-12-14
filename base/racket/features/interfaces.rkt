#lang racket

(define greeter<%>
  (interface () greet))

(define friendly-greeter%
  (class* object% (greeter<%>)
    (super-new)
    (define/public (greet name)
      (format "Hello, ~a!" name))))

(define (welcome greeter name)
  (unless (is-a? greeter greeter<%>)
    (error 'welcome "expected greeter<%>"))
  (send greeter greet name))

(displayln (welcome (new friendly-greeter%) "Ada"))
