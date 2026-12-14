* Interactive SPSS Syntax Editor session.
INPUT PROGRAM.
  COMPUTE x = 21.
  END CASE.
  END FILE.
END INPUT PROGRAM.
COMPUTE doubled = x * 2.
LIST VARIABLES=doubled.
EXECUTE.
