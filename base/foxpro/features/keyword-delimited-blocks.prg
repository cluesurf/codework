? classifySign(5)   && "positive"
? classifySign(-2)  && "negative"
? classifySign(0)   && "zero"

FUNCTION classifySign(n)
  IF n > 0
    RETURN "positive"
  ELSE
    IF n < 0
      RETURN "negative"
    ELSE
      RETURN "zero"
    ENDIF
  ENDIF
ENDFUNC
