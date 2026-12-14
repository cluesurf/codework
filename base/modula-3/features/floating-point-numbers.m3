MODULE FloatingPointNumbers;

IMPORT LongFloat;

PROCEDURE CircleArea (radius: LONGREAL): LONGREAL =
BEGIN
  RETURN 3.141592653589793D0 * radius * radius;
END CircleArea;

VAR
  area := CircleArea (2.5D0);
  zero: LONGREAL := 0.0D0;
  positiveInfinity: LONGREAL := 1.0D0 / zero;
  notANumber: LONGREAL := zero / zero;
BEGIN
  <* ASSERT NOT LongFloat.Finite (positiveInfinity) *>
  <* ASSERT LongFloat.IsNaN (notANumber) *>
  EVAL area;
END FloatingPointNumbers.
