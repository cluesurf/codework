#lang racket

(define (connect #:host host #:port port #:tls tls)
  (define scheme (if tls "https" "http"))
  (format "~a://~a:~a" scheme host port))

(displayln (connect #:tls #t #:port 443 #:host "example.com"))
