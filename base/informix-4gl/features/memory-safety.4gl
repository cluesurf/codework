MAIN
  -- Informix-4GL manages fixed-size arrays and records without raw pointers or GC.
  DEFINE values ARRAY[4] OF INTEGER
  DEFINE i, total INTEGER
  LET values[1] = 10
  LET values[2] = 20
  LET values[3] = 30
  LET values[4] = 40
  LET total = 0
  FOR i = 1 TO 4
    LET total = total + values[i]
  END FOR
  LET values[4] = 50
  DISPLAY total, " ", values[4]
END MAIN
