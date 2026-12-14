  PROGRAM
  MAP
ClassifySign PROCEDURE(LONG n),STRING
  END

  CODE
  MESSAGE(ClassifySign(5) & ', ' & ClassifySign(0) & ', ' & ClassifySign(-3))

ClassifySign PROCEDURE(LONG n)
  CODE
  IF n > 0
    RETURN 'positive'
  ELSIF n < 0
    RETURN 'negative'
  ELSE
    RETURN 'zero'
  END
