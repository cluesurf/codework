MAIN
  DEFINE nums ARRAY[5] OF INTEGER
  DEFINE label CHAR(10)
  DEFINE i, total INTEGER

  LET nums[1] = 10
  LET nums[2] = 20
  LET nums[3] = 30
  LET nums[4] = 40
  LET nums[5] = 50
  LET total = 0
  FOR i = 2 TO 4
    LET total = total + nums[i]
  END FOR
  LET label = "abcdef"
  DISPLAY total, " ", label[2, 4]
END MAIN
