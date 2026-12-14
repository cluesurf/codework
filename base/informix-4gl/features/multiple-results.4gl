MAIN
  DEFINE quotient, remainder INTEGER

  CALL divmod(17, 5) RETURNING quotient, remainder
  DISPLAY quotient, " ", remainder
END MAIN

FUNCTION divmod(dividend, divisor)
  DEFINE dividend, divisor INTEGER
  DEFINE q, r INTEGER
  LET q = dividend / divisor
  LET r = dividend MOD divisor
  RETURN q, r
END FUNCTION
