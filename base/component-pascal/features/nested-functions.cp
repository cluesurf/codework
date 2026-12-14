MODULE NestedFunctions;
  IMPORT Math;

  PROCEDURE Hypotenuse* (width, height: REAL): REAL;
    PROCEDURE Square (value: REAL): REAL;
    BEGIN
      RETURN value * value
    END Square;
  BEGIN
    RETURN Math.Sqrt(Square(width) + Square(height))
  END Hypotenuse;

END NestedFunctions.
