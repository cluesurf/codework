#lang racket

(define bank-account%
  (class object%
    (init-field owner balance)
    (super-new)
    (define/public (deposit amount)
      (set! balance (+ balance amount))
      balance)))

(define alice (new bank-account% [owner "Alice"] [balance 100]))
(define bob (new bank-account% [owner "Bob"] [balance 20]))

(displayln (send alice deposit 50))
(displayln (get-field balance bob))
