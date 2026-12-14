MODULE PosttestLoops;

PROCEDURE CountDigits (n: INTEGER): INTEGER =
VAR
  current: INTEGER := ABS (n);
  digits: INTEGER := 0;
BEGIN
  REPEAT
    current := current DIV 10;
    INC (digits);
  UNTIL current = 0;
  RETURN digits;
END CountDigits;

BEGIN
  EVAL CountDigits (0);
  EVAL CountDigits (4096);
END PosttestLoops.
