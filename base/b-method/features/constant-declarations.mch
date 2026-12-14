MACHINE RetryPolicy
CONSTANTS MAX_RETRIES
PROPERTIES
  MAX_RETRIES : NAT &
  MAX_RETRIES = 3
OPERATIONS
  total <-- totalAttempts(extra) =
  PRE extra : NAT
  THEN
    total := MAX_RETRIES + extra
  END
END
