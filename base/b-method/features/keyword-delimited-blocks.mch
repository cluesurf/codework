MACHINE SignClassifier
OPERATIONS
  label <-- classifySign(n) =
  PRE n : INT
  THEN
    IF n > 0 THEN
      label := "positive"
    ELSIF n < 0 THEN
      label := "negative"
    ELSE
      label := "zero"
    END
  END
END
