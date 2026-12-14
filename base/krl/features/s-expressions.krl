; Uniform nested S-expressions for definition, branching, and calls
(DEFINEQ
  (factorial (n)
    (COND
      ((ILEQ n 1) 1)
      (T (ITIMES n (factorial (SUB1 n)))))))

(factorial 5) ; => 120
