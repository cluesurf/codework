? halvings(1)   && 0
? halvings(16)  && 4

FUNCTION halvings(n)
  LOCAL steps
  steps = 0
  DO WHILE n > 1
    n = INT(n / 2)
    steps = steps + 1
  ENDDO
  RETURN steps
ENDFUNC
