#lang racket

(require racket/place)

(define (compute-at-place)
  (define worker
    (place ch
      (define pair (place-channel-get ch))
      (place-channel-put ch (* (first pair) (second pair)))))
  (place-channel-put worker '(7 6))
  (define result (place-channel-get worker))
  (place-wait worker)
  result)

(module+ main
  (displayln (compute-at-place)))
