#lang racket

(define (split-email text)
  (and (string? text)
       (let ([parts (string-split text "@")])
         (and (= (length parts) 2) parts))))

(define-match-expander email-split
  (syntax-rules ()
    [(_ user domain)
     (app split-email (list user domain))]))

(define (describe text)
  (match text
    [(email-split user domain) (format "~a at ~a" user domain)]
    [_ "not an email"]))

(displayln (describe "ada@clue.surf"))
(displayln (describe "invalid"))
