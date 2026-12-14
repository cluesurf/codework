(define-library (stats)
  (import (except (scheme base) min max abs))
  (export min max abs)
  (begin
    (define (min left right) (if (< left right) left right))
    (define (max left right) (if (> left right) left right))
    (define (abs value) (if (< value 0) (- value) value))))

(import (only (scheme base) newline)
        (only (scheme write) display)
        (only (stats) min max))

(display (min 3 7))
(newline)
(display (max 3 7))
(newline)
; Calling (abs -3) here raises an unbound-identifier error.
