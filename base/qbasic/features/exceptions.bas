DIM parsed AS INTEGER
ON ERROR GOTO BadInput
parsed = VAL("-4")
IF parsed <= 0 THEN ERROR 5
PRINT parsed
END

BadInput:
  parsed = 0
  PRINT parsed
  RESUME NextStep
NextStep:
  END
