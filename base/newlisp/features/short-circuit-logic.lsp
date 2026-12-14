(set 'probe-count 0)

(define (probe-side-effect)
  (inc probe-count)
  true)

(define (safe-divides divisor dividend)
  (and (!= divisor 0) (= (% dividend divisor) 0)))

(println (safe-divides 0 10))
(println (or true (probe-side-effect)))
(println probe-count)
