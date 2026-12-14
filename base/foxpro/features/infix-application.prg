LOCAL result
result = divides(3, 12)
? result        && .T.
? (12 % 3 = 0)  && .T. (infix modulo operator)

FUNCTION divides(a, b)
  RETURN (b % a = 0)
ENDFUNC
