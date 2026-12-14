(import (scheme base)
        (scheme write))

(define form '(+ 1 2))

(display form)
(newline)
(display (length form))
(newline)
(display (car form))
(newline)
(display (eq? (car form) '+))
(newline)
