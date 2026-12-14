MAIN
  DEFINE a, b, sum_ab, total DECIMAL(10, 2)
  DEFINE exact SMALLINT

  LET a = 0.1
  LET b = 0.2
  LET sum_ab = a + b
  LET total = 19.99 * 3
  LET exact = (sum_ab = 0.3)
  DISPLAY sum_ab, " ", total, " exact=", exact
END MAIN
