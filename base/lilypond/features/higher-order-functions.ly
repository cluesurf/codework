\version "2.24.0"

#(define (apply-twice fn value)
  (fn (fn value)))

#(ly:message "result=~a" (apply-twice (lambda (x) (+ x 3)) 4))
