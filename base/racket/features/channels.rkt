#lang racket

(define ch (make-channel))

(define producer
  (thread (lambda () (channel-put ch 21))))

(define received (channel-get ch))
(thread-wait producer)
(displayln (* received 2))
