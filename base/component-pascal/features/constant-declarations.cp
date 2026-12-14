MODULE ConstantDecls;

  CONST
    MaxRetries* = 3;

  PROCEDURE TotalAttempts* (extra: INTEGER): INTEGER;
  BEGIN
    RETURN MaxRetries + extra
  END TotalAttempts;

END ConstantDecls.
