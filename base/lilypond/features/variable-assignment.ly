\version "2.24.0"

#(define final-score
  (let ((score 10))
    (set! score (+ score 15))
    (set! score 40)
    score))

\markup #(number->string final-score)
