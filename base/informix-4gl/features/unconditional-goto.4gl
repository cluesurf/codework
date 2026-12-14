MAIN
  DISPLAY process(TRUE, FALSE)
  DISPLAY process(TRUE, TRUE)
END MAIN

FUNCTION process(ok1, ok2)
  DEFINE ok1, ok2 SMALLINT
  DEFINE cleaned SMALLINT
  LET cleaned = 0
  IF NOT ok1 THEN
    GOTO cleanup
  END IF
  IF NOT ok2 THEN
    GOTO cleanup
  END IF
  LABEL cleanup:
  LET cleaned = cleaned + 1
  RETURN cleaned
END FUNCTION
