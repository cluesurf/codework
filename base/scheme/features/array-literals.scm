(import (scheme base)
        (scheme write))

(define (inspect-primes)
  (let* ((primes #(2 3 5 7 11))
         (count (vector-length primes))
         (first (vector-ref primes 0))
         (last (vector-ref primes (- count 1))))
    (list count first last)))

(display (inspect-primes))
(newline)
