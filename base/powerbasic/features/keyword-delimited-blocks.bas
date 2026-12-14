#COMPILE EXE
#DIM ALL

FUNCTION ClassifySign(BYVAL n AS LONG) AS STRING
  IF n > 0 THEN
    FUNCTION = "positive"
  ELSEIF n < 0 THEN
    FUNCTION = "negative"
  ELSE
    FUNCTION = "zero"
  END IF
END FUNCTION

FUNCTION PBMAIN() AS LONG
  STDOUT ClassifySign(5) & " " & ClassifySign(-2) & " " & ClassifySign(0)
END FUNCTION
