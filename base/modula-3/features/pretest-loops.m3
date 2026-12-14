MODULE PretestLoops;

PROCEDURE Halvings (n: INTEGER): INTEGER =
VAR
  current: INTEGER := n;
  steps: INTEGER := 0;
BEGIN
  WHILE current > 1 DO
    current := current DIV 2;
    INC (steps);
  END;
  RETURN steps;
END Halvings;

BEGIN
  EVAL Halvings (16);
  EVAL Halvings (1);
END PretestLoops.
