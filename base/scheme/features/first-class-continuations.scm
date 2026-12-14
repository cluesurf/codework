(import (scheme base)
        (scheme write))

(define aborted
  (+ 10 (call/cc (lambda (k) (+ (k 5) 100)))))

(define normal
  (+ 10 (call/cc (lambda (k) (+ 2 3)))))

(display aborted)
(newline)
(display normal)
(newline)
