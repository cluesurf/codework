(import (scheme base)
        (scheme write))

(define (add-one n) (+ n 1))
(define (square-number n) (* n n))

(define (apply-all steps value)
  (if (null? steps)
      value
      (apply-all (cdr steps) ((car steps) value))))

(define operations (list add-one square-number))

(display (apply-all operations 3))
(newline)
