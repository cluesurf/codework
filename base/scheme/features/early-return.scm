(import (scheme base)
        (scheme write))

(define (first-even numbers)
  (call/cc
    (lambda (return)
      (for-each
        (lambda (value)
          (when (even? value)
            (return value)))
        numbers)
      -1)))

(display (first-even '(1 3 8 10)))
(newline)
(display (first-even '(1 3 5)))
(newline)
