DECLARE FUNCTION Divides% (a AS INTEGER, b AS INTEGER)
PRINT Divides%(3, 12)
END

FUNCTION Divides% (a AS INTEGER, b AS INTEGER)
  IF (b MOD a) = 0 THEN
    Divides% = -1
  ELSE
    Divides% = 0
  END IF
END FUNCTION
