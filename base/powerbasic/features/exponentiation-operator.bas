#COMPILE EXE
#DIM ALL

FUNCTION PBMAIN() AS LONG
  LOCAL nested, negated AS DOUBLE
  nested = 2 ^ (3 ^ 2)
  negated = -2 ^ 2
  STDOUT FORMAT$(nested) & " " & FORMAT$(negated)
END FUNCTION
