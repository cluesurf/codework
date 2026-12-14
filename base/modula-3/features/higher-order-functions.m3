MODULE HigherOrderFunctions;

TYPE
  UnaryInt = PROCEDURE (x: INTEGER): INTEGER;

PROCEDURE AddThree (x: INTEGER): INTEGER =
BEGIN
  RETURN x + 3;
END AddThree;

PROCEDURE DoubleValue (x: INTEGER): INTEGER =
BEGIN
  RETURN x * 2;
END DoubleValue;

PROCEDURE ApplyTwice (operation: UnaryInt; value: INTEGER): INTEGER =
BEGIN
  RETURN operation (operation (value));
END ApplyTwice;

BEGIN
  EVAL ApplyTwice (AddThree, 4);
  EVAL ApplyTwice (DoubleValue, 3);
END HigherOrderFunctions.
