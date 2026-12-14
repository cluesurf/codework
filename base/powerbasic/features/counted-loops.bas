#COMPILE EXE
#DIM ALL

FUNCTION PBMAIN() AS LONG
  LOCAL i, total AS LONG
  total = 0
  FOR i = 1 TO 5 STEP 1
    total = total + i * i
  NEXT i
  STDOUT FORMAT$(total)
END FUNCTION
