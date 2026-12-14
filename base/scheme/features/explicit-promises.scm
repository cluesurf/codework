(import (scheme base)
        (scheme lazy)
        (scheme write))

(define run-count 0)

(define deferred-total
  (delay
    (set! run-count (+ run-count 1))
    (* 7 6)))

(display run-count)
(newline)
(display (list (force deferred-total) run-count))
(newline)
(display (list (force deferred-total) run-count))
(newline)
