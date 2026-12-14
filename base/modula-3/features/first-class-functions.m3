MODULE FirstClassFunctions;

TYPE
  UnaryOp = PROCEDURE (value: INTEGER): INTEGER;

PROCEDURE AddOne (value: INTEGER): INTEGER =
BEGIN
  RETURN value + 1;
END AddOne;

PROCEDURE Square (value: INTEGER): INTEGER =
BEGIN
  RETURN value * value;
END Square;

PROCEDURE ApplyAll (READONLY operations: ARRAY OF UnaryOp; start: INTEGER): INTEGER =
VAR
  current: INTEGER := start;
BEGIN
  FOR i := FIRST (operations) TO LAST (operations) DO
    current := operations[i] (current);
  END;
  RETURN current;
END ApplyAll;

CONST
  Pipeline = ARRAY [0..1] OF UnaryOp {AddOne, Square};
BEGIN
  EVAL ApplyAll (Pipeline, 3);
END FirstClassFunctions.
