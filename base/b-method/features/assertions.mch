MACHINE RatioGuard
OPERATIONS
  res <-- positiveRatio(numerator, denominator) =
  PRE numerator : INT & denominator : INT
  THEN
    ASSERT denominator > 0 THEN
      res := numerator / denominator
    END
  END
END
