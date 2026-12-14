MAIN
  DISPLAY halvings(1)
  DISPLAY halvings(16)
END MAIN

FUNCTION halvings(n)
  DEFINE n, steps INTEGER
  LET steps = 0
  WHILE n > 1
    LET n = n / 2
    LET steps = steps + 1
  END WHILE
  RETURN steps
END FUNCTION
