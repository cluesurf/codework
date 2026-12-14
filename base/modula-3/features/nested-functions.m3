MODULE NestedFunctions;

IMPORT Math;

PROCEDURE Hypotenuse (width, height: LONGREAL): LONGREAL =

  PROCEDURE Square (value: LONGREAL): LONGREAL =
  BEGIN
    RETURN value * value;
  END Square;

BEGIN
  RETURN Math.sqrt (Square (width) + Square (height));
END Hypotenuse;

BEGIN
  EVAL Hypotenuse (3.0D0, 4.0D0);
  EVAL Hypotenuse (5.0D0, 12.0D0);
END NestedFunctions.
