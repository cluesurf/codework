DECLARE FUNCTION Halvings% (n AS INTEGER)
PRINT Halvings%(1); Halvings%(16)
END

FUNCTION Halvings% (n AS INTEGER)
  DIM value AS INTEGER
  DIM steps AS INTEGER
  value = n
  steps = 0
  DO WHILE value > 1
    value = value \ 2
    steps = steps + 1
  LOOP
  Halvings% = steps
END FUNCTION
