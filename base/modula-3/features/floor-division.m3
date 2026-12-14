MODULE FloorDivision;

(* Modula-3 DIV rounds integer quotients toward negative infinity (floor division). *)
VAR
  positiveQuotient := 7 DIV 2;
  negativeQuotient := (-7) DIV 2;
  bothNegative := (-7) DIV (-2);
  truncatedTowardZero := TRUNC (-7.0D0 / 2.0D0);
BEGIN
  <* ASSERT positiveQuotient = 3 *>
  <* ASSERT negativeQuotient = -4 *>
  <* ASSERT bothNegative = 3 *>
  <* ASSERT truncatedTowardZero = -3 *>
END FloorDivision.
