(DEFINEQ
  (FIRST-EVEN (LAMBDA (NUMS)
    (PROG ()
      (FOR N IN NUMS DO
        (COND
          ((ZEROP (IREMAINDER N 2)) (RETURN N))))
      (RETURN -1)))))

(PRINT (FIRST-EVEN (QUOTE (3 7 8 10))))
