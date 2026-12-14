DEFINE probeCount INTEGER

MAIN
  DEFINE ok, skipped SMALLINT
  LET probeCount = 0
  LET ok = safeDivides(0, 10)
  LET skipped = TRUE OR probeSideEffect()
  DISPLAY ok, " ", skipped, " probes=", probeCount
END MAIN

FUNCTION safeDivides(divisor, dividend)
  DEFINE divisor, dividend INTEGER
  IF divisor = 0 THEN
    RETURN FALSE
  END IF
  RETURN (dividend MOD divisor) = 0
END FUNCTION

FUNCTION probeSideEffect()
  LET probeCount = probeCount + 1
  RETURN TRUE
END FUNCTION
