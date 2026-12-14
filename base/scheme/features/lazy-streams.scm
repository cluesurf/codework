(import (scheme base)
        (scheme write)
        (srfi 41))

(define (naturals-from start)
  (stream-cons start (naturals-from (+ start 1))))

(define (first-even-naturals count)
  (let* ((naturals (naturals-from 1))
         (evens (stream-filter even? naturals)))
    (stream->list (stream-take count evens))))

(display (first-even-naturals 4))
(newline)
