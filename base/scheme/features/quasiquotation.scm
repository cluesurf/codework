(import (scheme base)
        (scheme eval)
        (scheme write))

(define scale 3)
(define form `(* ,scale x))
(define program `(let ((x 5)) ,form))

(display form)
(newline)
(display (eval program (environment '(scheme base))))
(newline)
