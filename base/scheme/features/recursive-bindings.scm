(import (scheme base)
        (scheme write))

(letrec ((factorial
          (lambda (n)
            (if (<= n 1)
                1
                (* n (factorial (- n 1)))))))
  (display (factorial 5))
  (newline)
  (display (factorial 0))
  (newline))
