#lang racket

(define ports
  #hash(("http" . 80)
        ("https" . 443)
        ("ssh" . 22)))

(define (lookup-port protocol)
  (hash-ref ports protocol))

(displayln (lookup-port "https"))
(displayln (lookup-port "ssh"))
