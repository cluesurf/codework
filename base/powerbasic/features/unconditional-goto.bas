#COMPILE EXE
#DIM ALL

FUNCTION ProcessSteps(BYVAL ok1 AS LONG, BYVAL ok2 AS LONG) AS STRING
  LOCAL status AS STRING
  status = "ok"
  IF ok1 = 0 THEN status = "fail1" : GOTO Cleanup
  IF ok2 = 0 THEN status = "fail2" : GOTO Cleanup
Cleanup:
  FUNCTION = status & ":cleaned"
END FUNCTION

FUNCTION PBMAIN() AS LONG
  STDOUT ProcessSteps(1, 0)
END FUNCTION
