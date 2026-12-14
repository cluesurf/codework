MODULE Assertions;

  PROCEDURE PositiveRatio* (numerator, denominator: REAL): REAL;
  BEGIN
    ASSERT(denominator > 0.0, 20);
    RETURN numerator / denominator
  END PositiveRatio;

END Assertions.
