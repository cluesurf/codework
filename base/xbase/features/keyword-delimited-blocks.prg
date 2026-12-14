FUNCTION ClassifySign( n )
   IF n > 0
      RETURN "positive"
   ELSEIF n < 0
      RETURN "negative"
   ELSE
      RETURN "zero"
   ENDIF
