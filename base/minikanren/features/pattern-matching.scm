; Structural pattern matching via Scheme match library
(define (classify-score score)
  (match score
    (100 "perfect")
    (n (guard (and (>= n 80) (<= n 99))) "strong")
    (n (guard (and (>= n 60) (<= n 79))) "passing")
    (_ "retry")))

(map classify-score '(100 88 65 42))
; => ("perfect" "strong" "passing" "retry")
