MODULE Assertions;

PROCEDURE PositiveRatio (numerator, denominator: INTEGER): INTEGER =
BEGIN
  <* ASSERT denominator > 0 *>
  RETURN numerator DIV denominator;
END PositiveRatio;

BEGIN
  EVAL PositiveRatio (10, 2);
END Assertions.
