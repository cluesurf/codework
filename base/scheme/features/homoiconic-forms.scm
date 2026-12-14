(import (scheme base)
        (scheme eval)
        (scheme write))

(define form '(+ 2 3))
(define operator (car form))
(define transformed (cons '* (cdr form)))

(display operator)
(newline)
(display transformed)
(newline)
(display (eval transformed (environment '(scheme base))))
(newline)
