(import (scheme base)
        (scheme eval)
        (scheme read)
        (scheme write))

(define (eval-source source)
  (let ((expression (read (open-input-string source))))
    (eval expression (environment '(scheme base)))))

(display (eval-source "(* 6 7)"))
(newline)
(display (eval-source "(+ 10 (* 5 2))"))
(newline)
