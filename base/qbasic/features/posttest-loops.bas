DECLARE FUNCTION CountDigits% (n AS LONG)
PRINT CountDigits%(0); CountDigits%(4096)
END

FUNCTION CountDigits% (n AS LONG)
  DIM value AS LONG
  DIM digits AS INTEGER
  value = n
  digits = 0
  DO
    value = value \ 10
    digits = digits + 1
  LOOP WHILE value > 0
  CountDigits% = digits
END FUNCTION
