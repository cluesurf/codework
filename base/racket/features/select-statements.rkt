#lang racket

(define (select-ready-channel)
  (define ch-a (make-channel))
  (define ch-b (make-channel))
  (thread (lambda () (channel-put ch-a "readyA")))
  (sync (handle-evt ch-a (lambda (value) value))
        (handle-evt ch-b (lambda (value) value))))

(displayln (select-ready-channel))
