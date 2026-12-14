\version "2.24.0"

#(define (factorial n)
  (if (<= n 1)
      1
      (* n (factorial (- n 1)))))

\markup #(number->string (factorial 5))
