(import (scheme base)
        (scheme write))

(define middle '(2 3 4))
(define combined `(1 ,@middle 5))
(define empty-middle '())
(define compact `(1 ,@empty-middle 5))

(display combined)
(newline)
(display compact)
(newline)
