(define (parity-label n)
  (let (label (if (= (% n 2) 0) "even" "odd"))
    label))

(println (parity-label 8))
(println (parity-label 7))
