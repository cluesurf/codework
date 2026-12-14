; Quoted string literal with escaped quotes and trailing newline
(define greeting "Hello, \"world\"\n")

(run* (q)
  (== q (list (string-length greeting)
              (char=? (string-ref greeting (- (string-length greeting) 1)) #\newline))))
; => ((15 #t))
