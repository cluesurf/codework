(fn truncate-toward-zero [numerator denominator]
  (local quotient (/ numerator denominator))
  (if (< quotient 0) (math.ceil quotient) (math.floor quotient)))

(print (// 7 2))
(print (// -7 2))
(print (// -7 -2))
(print (truncate-toward-zero -7 2))
