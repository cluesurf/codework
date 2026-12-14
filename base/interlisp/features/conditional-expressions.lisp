(DEFINEQ
  (CLASSIFY-TEMP (LAMBDA (TEMP)
    ((LAMBDA (TIER) TIER)
      (COND
        ((IGEQ TEMP 30) "hot")
        ((IGEQ TEMP 15) "mild")
        (T "cold"))))))

(PRINT (CLASSIFY-TEMP 22))
