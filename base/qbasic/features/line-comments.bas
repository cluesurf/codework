' Compute twice the input integer
DECLARE FUNCTION DoubleValue% (n AS INTEGER)
PRINT DoubleValue%(21)
END

FUNCTION DoubleValue% (n AS INTEGER)
  DoubleValue% = n * 2 ' multiply n by 2 and return the result
END FUNCTION
