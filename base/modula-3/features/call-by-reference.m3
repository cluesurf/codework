MODULE CallByReference;

PROCEDURE SwapValues (VAR left, right: INTEGER) =
VAR
  saved: INTEGER;
BEGIN
  saved := left;
  left := right;
  right := saved;
END SwapValues;

VAR
  alpha: INTEGER := 10;
  beta: INTEGER := 25;
BEGIN
  SwapValues (alpha, beta);
END CallByReference.
