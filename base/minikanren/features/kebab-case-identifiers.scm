; Hyphenated identifiers tokenize cleanly as single symbols
(define (compute-net-total gross-amount discount-amount)
  (- gross-amount discount-amount))

(run* (net-total)
  (== net-total (compute-net-total 250 45)))
; => (205)
