  PROGRAM
  MAP
Halvings PROCEDURE(LONG n),LONG
  END

  CODE
  MESSAGE('1 -> ' & Halvings(1) & ', 16 -> ' & Halvings(16))

Halvings PROCEDURE(LONG n)
steps LONG(0)
  CODE
  LOOP WHILE n > 1
    n = INT(n / 2)
    steps += 1
  END
  RETURN steps
