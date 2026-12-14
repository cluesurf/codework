(PROG (FACT)
  (SETQ FACT
    (FUNCTION
      (LAMBDA (N)
        (COND
          ((ILEQ N 1) 1)
          (T (ITIMES N (APPLY* FACT (IDIFFERENCE N 1))))))
      (FACT)))
  (PRINT (APPLY* FACT 5)))
