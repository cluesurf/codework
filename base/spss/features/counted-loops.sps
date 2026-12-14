INPUT PROGRAM.
  COMPUTE sum_squares = 0.
  LOOP #i = 1 TO 5 BY 1.
    COMPUTE sum_squares = sum_squares + (#i ** 2).
  END LOOP.
  END CASE.
  END FILE.
END INPUT PROGRAM.
LIST VARIABLES=sum_squares.
EXECUTE.
