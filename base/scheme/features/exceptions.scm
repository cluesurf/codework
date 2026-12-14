(import (scheme base)
        (scheme write))

(define (parse-positive text)
  (let ((number (string->number text)))
    (if (and number (exact-integer? number) (> number 0))
        number
        (error "expected a positive integer" text))))

(define (safe-positive text)
  (guard (condition
          ((error-object? condition) 0))
    (parse-positive text)))

(display (safe-positive "12"))
(newline)
(display (safe-positive "-4"))
(newline)
