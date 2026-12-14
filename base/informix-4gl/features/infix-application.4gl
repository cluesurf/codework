MAIN
  DISPLAY divides(3, 12)
  DISPLAY divides(5, 12)
END MAIN

FUNCTION divides(a, b)
  DEFINE a, b INTEGER
  -- MOD is an infix binary operator in Informix-4GL
  IF (b MOD a) = 0 THEN
    RETURN TRUE
  ELSE
    RETURN FALSE
  END IF
END FUNCTION
