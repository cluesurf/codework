MODULE ConstantDeclarations;

CONST
  MaxRetries = 3;

PROCEDURE TotalAttempts (extra: INTEGER): INTEGER =
BEGIN
  RETURN MaxRetries + extra;
END TotalAttempts;

BEGIN
  EVAL TotalAttempts (2);
END ConstantDeclarations.
