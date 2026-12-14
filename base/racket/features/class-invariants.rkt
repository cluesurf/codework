#lang racket

(define non-negative? (and/c exact-integer? (>=/c 0)))

(define/contract account%
  (class/c
   (init-field [balance non-negative?])
   [deposit (->m non-negative? non-negative?)]
   [withdraw (->m non-negative? non-negative?)])
  (class object%
    (init-field balance)
    (super-new)
    (define/public (deposit n)
      (set! balance (+ balance n))
      balance)
    (define/public (withdraw n)
      (set! balance (- balance n))
      balance)))

(define acct (new account% [balance 10]))
(displayln (send acct withdraw 4))
(with-handlers ([exn:fail:contract? (lambda (e) (displayln (exn-message e)))])
  (send (new account% [balance 10]) withdraw 15))
