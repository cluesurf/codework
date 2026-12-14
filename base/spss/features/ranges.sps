INPUT PROGRAM.
  COMPUTE range_sum = 0.
  LOOP #v = 2 TO 10 BY 2.
    COMPUTE range_sum = range_sum + #v.
  END LOOP.
  END CASE.
  END FILE.
END INPUT PROGRAM.
LIST VARIABLES=range_sum.
EXECUTE.
