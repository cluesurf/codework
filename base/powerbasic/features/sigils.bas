#COMPILE EXE

FUNCTION PBMAIN() AS LONG
  LOCAL count&
  LOCAL meta$
  DIM scores&(1 TO 2)
  count& = 2
  scores&(1) = 10
  scores&(2) = 20
  meta$ = "active=1"
  STDOUT meta$ & " total=" & FORMAT$(count& + UBOUND(scores&))
END FUNCTION
