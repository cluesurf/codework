#COMPILE EXE
#DIM ALL

FUNCTION PBMAIN() AS LONG
  DIM values(0 TO 3) AS LONG
  ARRAY ASSIGN values() = 10, 20, 30, 40
  LOCAL basePtr, p AS LONG PTR
  basePtr = VARPTR(values(0))
  p = basePtr
  INCR p : INCR p
  STDOUT "val=" & FORMAT$(@p) & " diff=" & FORMAT$((VARPTR(values(3)) - basePtr) \ SIZEOF(LONG))
END FUNCTION
