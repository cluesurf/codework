DECLARE FUNCTION ProcessSteps$ (ok1 AS INTEGER, ok2 AS INTEGER)
PRINT ProcessSteps$(-1, 0)
END

FUNCTION ProcessSteps$ (ok1 AS INTEGER, ok2 AS INTEGER)
  DIM status AS STRING
  status = "ok"
  IF ok1 = 0 THEN status = "fail1": GOTO Cleanup
  IF ok2 = 0 THEN status = "fail2": GOTO Cleanup
Cleanup:
  ProcessSteps$ = status + ":cleaned"
END FUNCTION
