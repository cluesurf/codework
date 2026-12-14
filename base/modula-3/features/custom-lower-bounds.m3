MODULE CustomLowerBounds;

TYPE
  TempRange = ARRAY [-2..2] OF INTEGER;

CONST
  Temps = TempRange {-10, -5, 0, 5, 10};

PROCEDURE SumExtremes (): INTEGER =
BEGIN
  RETURN Temps[-2] + Temps[2];
END SumExtremes;

BEGIN
  <* ASSERT Temps[-2] = -10 *>
  <* ASSERT SumExtremes () = 0 *>
END CustomLowerBounds.
