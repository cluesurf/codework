MODULE CountedLoops;

  PROCEDURE SumOfSquares* (): INTEGER;
    VAR i, total: INTEGER;
  BEGIN
    total := 0;
    FOR i := 1 TO 5 BY 1 DO
      total := total + i * i
    END;
    RETURN total
  END SumOfSquares;

END CountedLoops.
