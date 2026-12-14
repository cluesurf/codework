  PROGRAM
  MAP
  END
items LONG,DIM(5)
i     LONG
total LONG(0)

  CODE
  items[1] = 3; items[2] = -1; items[3] = 4; items[4] = -2; items[5] = 5
  LOOP i = 1 TO 5
    IF items[i] < 0
      CYCLE
    END
    total += items[i]
  END
  MESSAGE(total)
