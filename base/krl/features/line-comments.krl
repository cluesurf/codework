; Compute twice the supplied integer argument
(DEFINEQ
  (doubleValue (n)
    (ITIMES 2 n))) ; multiply n by 2 and return the product

(doubleValue 7) ; => 14
