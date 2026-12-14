CONST MaxRetries = 3
DECLARE FUNCTION TotalAttempts% (extra AS INTEGER)
PRINT TotalAttempts%(2)
END

FUNCTION TotalAttempts% (extra AS INTEGER)
  TotalAttempts% = MaxRetries + extra
END FUNCTION
