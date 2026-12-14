(import (scheme base)
        (scheme write))

(define final-value
  (let* ((value "42")
         (value (string->number value))
         (value (* value 2)))
    value))

(display final-value)
(newline)
