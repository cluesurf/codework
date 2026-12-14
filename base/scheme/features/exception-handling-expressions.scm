(import (scheme base)
        (scheme write))

(define (parse-integer text)
  (let ((parsed (string->number text)))
    (if (and parsed (exact-integer? parsed))
        parsed
        (raise (list 'parse-error text)))))

(define (parse-or-default text fallback)
  (guard (condition
          (else fallback))
    (parse-integer text)))

(display (parse-or-default "42" 0))
(newline)
(display (parse-or-default "bad" 0))
(newline)
