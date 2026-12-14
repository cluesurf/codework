MAIN
  DISPLAY classifySign(7)
  DISPLAY classifySign(-2)
  DISPLAY classifySign(0)
END MAIN

FUNCTION classifySign(n)
  DEFINE n INTEGER
  IF n > 0 THEN
    RETURN "positive"
  ELSE
    IF n < 0 THEN
      RETURN "negative"
    ELSE
      RETURN "zero"
    END IF
  END IF
END FUNCTION
