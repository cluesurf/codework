MAIN
  DEFINE items ARRAY[5] OF INTEGER
  DEFINE i, total INTEGER

  LET items[1] = 3
  LET items[2] = -1
  LET items[3] = 4
  LET items[4] = -2
  LET items[5] = 5
  LET total = 0
  FOR i = 1 TO 5
    IF items[i] < 0 THEN
      CONTINUE FOR
    END IF
    LET total = total + items[i]
  END FOR
  DISPLAY total
END MAIN
