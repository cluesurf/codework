(define (circle-area radius)
  (mul 3.141592653589793 radius radius))

(set 'area (circle-area 2.5))
(set 'pos-inf (div 1.0 0.0))
(set 'nan-val (div 0.0 0.0))

(println area)
(println pos-inf)
(println (NaN? nan-val))
