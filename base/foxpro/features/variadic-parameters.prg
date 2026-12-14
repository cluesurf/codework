? sumAll(1, 2, 3, 4)  && 10

FUNCTION sumAll
  LPARAMETERS v1, v2, v3, v4, v5, v6, v7, v8
  LOCAL i, total
  total = 0
  FOR i = 1 TO PCOUNT()
    total = total + EVALUATE("v" + TRANSFORM(i))
  ENDFOR
  RETURN total
ENDFUNC
