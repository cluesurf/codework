#lang racket

(struct ok (value) #:transparent)
(struct err (message) #:transparent)

(define (parse-port text)
  (define n (string->number text))
  (cond
    [(not (exact-integer? n)) (err "invalid port")]
    [(or (< n 1) (> n 65535)) (err "out of range")]
    [else (ok n)]))

(displayln (parse-port "8080"))
(displayln (parse-port "0"))
(displayln (parse-port "abc"))
