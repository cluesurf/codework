#lang racket

(define (naturals-from n)
  (stream-cons n (naturals-from (+ n 1))))

(define (first-even-naturals count)
  (define evens (stream-filter even? (naturals-from 1)))
  (stream->list (stream-take evens count)))

(displayln (first-even-naturals 4))
