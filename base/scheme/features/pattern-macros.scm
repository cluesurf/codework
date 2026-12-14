(import (except (scheme base) unless)
        (scheme write))

(define-syntax unless
  (syntax-rules ()
    ((unless condition body1 body2 ...)
     (if (not condition)
         (begin body1 body2 ...)))))

(let ((total 0))
  (unless #f (set! total 99))
  (unless #t (set! total 0))
  (display total)
  (newline))
