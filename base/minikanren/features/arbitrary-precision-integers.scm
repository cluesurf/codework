; Scheme/miniKanren exact integers grow automatically past 64 bits
(define (factorial n)
  (if (<= n 1) 1 (* n (factorial (- n 1)))))

(run* (q)
  (== q (list (expt 2 100) (factorial 30))))
; => ((1267650600228229401496703205376 265252859812191058636308480000000))
