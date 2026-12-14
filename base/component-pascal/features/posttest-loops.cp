MODULE PosttestLoops;

  PROCEDURE CountDigits* (n: INTEGER): INTEGER;
    VAR digits: INTEGER;
  BEGIN
    digits := 0;
    REPEAT
      n := n DIV 10;
      INC(digits)
    UNTIL n = 0;
    RETURN digits
  END CountDigits;

END PosttestLoops.
