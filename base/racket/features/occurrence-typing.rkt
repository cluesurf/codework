#lang typed/racket

(: format-union (-> (U Integer String) Integer))
(define (format-union value)
  (if (exact-integer? value)
      (+ value 1)
      (string-length value)))

(displayln (format-union 9))
(displayln (format-union "hello"))
