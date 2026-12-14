DECLARE FUNCTION ClassifySign$ (n AS INTEGER)
PRINT ClassifySign$(7); " "; ClassifySign$(-3); " "; ClassifySign$(0)
END

FUNCTION ClassifySign$ (n AS INTEGER)
  IF n > 0 THEN
    ClassifySign$ = "positive"
  ELSEIF n < 0 THEN
    ClassifySign$ = "negative"
  ELSE
    ClassifySign$ = "zero"
  END IF
END FUNCTION
