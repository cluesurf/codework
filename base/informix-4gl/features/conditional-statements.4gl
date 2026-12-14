MAIN
  CALL record_sign(5)
  CALL record_sign(0)
  CALL record_sign(-3)
END MAIN

FUNCTION record_sign(n)
  DEFINE n INTEGER
  DEFINE tag CHAR(4)
  IF n > 0 THEN
    LET tag = "pos"
  ELSE
    IF n = 0 THEN
      LET tag = "zero"
    ELSE
      LET tag = "neg"
    END IF
  END IF
  DISPLAY tag CLIPPED
END FUNCTION
