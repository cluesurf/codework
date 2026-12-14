  PROGRAM
  MAP
  END
i     LONG
total LONG(0)

  CODE
  LOOP i = 1 TO 5 BY 1
    total += i * i
  END
  MESSAGE(total)
