#lang racket

(define (rendezvous-transfer)
  (define ch (make-channel))
  (define status (box "waiting"))
  (define sender
    (thread
     (lambda ()
       (channel-put ch "ping")
       (set-box! status "sent"))))
  (define message (channel-get ch))
  (thread-wait sender)
  (list message (unbox status)))

(displayln (rendezvous-transfer))
