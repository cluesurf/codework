  PROGRAM
  MAP
CountDigits PROCEDURE(LONG n),LONG
  END

  CODE
  MESSAGE('0 -> ' & CountDigits(0) & ', 4096 -> ' & CountDigits(4096))

CountDigits PROCEDURE(LONG n)
digits LONG(0)
  CODE
  LOOP
    n = INT(n / 10)
    digits += 1
  UNTIL n = 0
  RETURN digits
