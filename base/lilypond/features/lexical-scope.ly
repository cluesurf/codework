\version "2.24.0"

#(define base 10)
#(define (add-base x) (+ x base))

#(define result
  (let ((base 100))
    (add-base 5)))

\markup #(number->string result)
