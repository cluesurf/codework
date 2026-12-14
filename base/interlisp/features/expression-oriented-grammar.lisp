(DEFINEQ
  (PARITY-LABEL (LAMBDA (N)
    ((LAMBDA (LABEL) LABEL)
      (COND
        ((ZEROP (IREMAINDER N 2)) "even")
        (T "odd"))))))

(PRINT (PARITY-LABEL 4))
