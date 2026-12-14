#COMPILE EXE
#DIM ALL

FUNCTION Greet(BYVAL name AS STRING, OPTIONAL BYVAL punctuation AS STRING) AS STRING
  IF ISMISSING(punctuation) THEN punctuation = "!"
  FUNCTION = "Hello, " & name & punctuation
END FUNCTION

FUNCTION PBMAIN() AS LONG
  STDOUT Greet("Ada")
  STDOUT Greet("Ada", "?")
END FUNCTION
