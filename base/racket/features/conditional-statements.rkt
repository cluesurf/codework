#lang racket

(define (record-sign n log-box)
  (cond
    [(> n 0) (set-box! log-box (append (unbox log-box) '("pos")))]
    [(= n 0) (set-box! log-box (append (unbox log-box) '("zero")))]
    [else    (set-box! log-box (append (unbox log-box) '("neg")))]))

(define log (box '()))
(record-sign 4 log)
(record-sign 0 log)
(record-sign -9 log)
(displayln (unbox log))
