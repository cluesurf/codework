#lang racket

(define (format-tag prefix text)
  (string-append prefix text))

(define info-log (curry format-tag "[info] "))
(displayln (info-log "ready"))
