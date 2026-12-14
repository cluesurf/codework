MAIN
  DEFINE small SMALLINT
  DEFINE port INTEGER
  DEFINE counter INT8

  LET small = 127
  LET port = 65535
  LET counter = 1000000000000
  -- SMALLINT is 2 bytes, INTEGER is 4 bytes, INT8 is 8 bytes.
  DISPLAY small, " ", port, " ", counter
END MAIN
