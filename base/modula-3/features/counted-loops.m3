MODULE CountedLoops;

PROCEDURE SumSquares (low, high: INTEGER): INTEGER =
VAR
  total: INTEGER := 0;
BEGIN
  FOR i := low TO high BY 1 DO
    total := total + i * i;
  END;
  RETURN total;
END SumSquares;

BEGIN
  EVAL SumSquares (1, 5);
  EVAL SumSquares (1, 3);
END CountedLoops.
