(DEFINEQ
  (FIB (LAMBDA (N)
    (COND
      ((ILEQ N 1) N)
      (T (IPLUS (FIB (IDIFFERENCE N 1))
                (FIB (IDIFFERENCE N 2))))))))

(* Profile execution time/memory and trace function calls *)
(TIMEALL (FIB 30))
(TRACE FIB)
