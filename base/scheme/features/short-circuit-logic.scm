(import (scheme base)
        (scheme write))

(define probe-count 0)

(define (safe-divides divisor dividend)
  (and (not (= divisor 0))
       (= (remainder dividend divisor) 0)))

(define (probe-side-effect)
  (set! probe-count (+ probe-count 1))
  #t)

(display (safe-divides 0 10))
(newline)
(display (list (or #t (probe-side-effect)) probe-count))
(newline)
