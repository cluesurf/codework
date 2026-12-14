MAIN
  DISPLAY pickLabel(TRUE)
  DISPLAY pickLabel(FALSE)
END MAIN

FUNCTION pickLabel(flag)
  DEFINE flag SMALLINT
  DEFINE label CHAR(10)
  -- All local variables in Informix-4GL have function-wide scope.
  IF flag THEN
    LET label = "active"
  ELSE
    LET label = "idle"
  END IF
  RETURN label CLIPPED
END FUNCTION
