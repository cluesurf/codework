MODULE PretestLoops;

  PROCEDURE Halvings* (n: INTEGER): INTEGER;
    VAR steps: INTEGER;
  BEGIN
    steps := 0;
    WHILE n > 1 DO
      n := n DIV 2;
      INC(steps)
    END;
    RETURN steps
  END Halvings;

END PretestLoops.
