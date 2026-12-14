(import (scheme base)
        (scheme write))

(define (divmod dividend divisor)
  (values (quotient dividend divisor)
          (remainder dividend divisor)))

(let-values (((whole leftover) (divmod 17 5)))
  (display (list whole leftover))
  (newline))
