MODULE BlockScope;

TYPE
  IntPair = RECORD
    innerTotal: INTEGER;
    outerTotal: INTEGER;
  END;

PROCEDURE BlockScopeDemo (): IntPair =
VAR
  total: INTEGER := 10;
  innerTotal: INTEGER := 0;
BEGIN
  VAR
    total: INTEGER := 25;
  BEGIN
    innerTotal := total;
  END;
  RETURN IntPair {innerTotal := innerTotal, outerTotal := total};
END BlockScopeDemo;

BEGIN
  EVAL BlockScopeDemo ();
END BlockScope.
