; Run directly via `scheme --script hello.scm` with no compile step
(define (greeto name out)
  (== out (string-append "Hello, " name "!")))

(display (car (run 1 (q) (greeto "Ada" q))))
(newline)
