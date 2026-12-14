; Complete interleaving infinite stream of natural numbers
(define (naturalso n out)
  (conde
    ((== out n))
    ((naturalso (+ n 1) out))))

(define (even-naturalso n out)
  (fresh (x)
    (naturalso n x)
    (project (x)
      (if (even? x) (== out x) (== #t #f)))))

; Pulls only the first 4 even elements without diverging
(run 4 (q) (even-naturalso 1 q))
; => (2 4 6 8)
