INPUT PROGRAM.
  STRING greeting (A32).
  COMPUTE greeting = CONCAT('Hello, "world"', STRING(10, PIB1)).
  COMPUTE char_count = CHAR.LENGTH(RTRIM(greeting)).
  END CASE.
  END FILE.
END INPUT PROGRAM.
LIST VARIABLES=greeting char_count.
EXECUTE.
