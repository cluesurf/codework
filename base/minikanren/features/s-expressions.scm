; Uniform parenthesized S-expressions for definitions, branches, and calls
(define (factorial n)
  (if (<= n 1)
      1
      (* n (factorial (- n 1)))))

(run* (q)
  (== q (factorial 5)))
; => (120)
