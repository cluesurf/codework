MAIN
  DEFINE i, total INTEGER

  LET total = 0
  FOR i = 1 TO 5 STEP 1
    LET total = total + (i * i)
  END FOR
  DISPLAY total
END MAIN
