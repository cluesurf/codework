#lang racket

(struct resource-handle (label) #:transparent)

(define cleanup-log '())
(define executor (make-will-executor))

(let ([handle (resource-handle "connection")])
  (will-register executor handle
                 (lambda (_h)
                   (set! cleanup-log (append cleanup-log '("released"))))))

(collect-garbage)
(collect-garbage)
(will-try-execute executor)
(displayln cleanup-log)
