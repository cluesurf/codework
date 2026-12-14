MODULE CallByReference;

  PROCEDURE SwapValues* (VAR left, right: INTEGER);
    VAR temp: INTEGER;
  BEGIN
    temp := left;
    left := right;
    right := temp
  END SwapValues;

  PROCEDURE Verify* (): BOOLEAN;
    VAR alpha, beta: INTEGER;
  BEGIN
    alpha := 10;
    beta := 25;
    SwapValues(alpha, beta);
    RETURN (alpha = 25) & (beta = 10)
  END Verify;

END CallByReference.
