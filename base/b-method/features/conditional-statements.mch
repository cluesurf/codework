MACHINE SignLog
VARIABLES log
INVARIANT log : seq(STRING)
INITIALISATION log := []
OPERATIONS
  record_sign(n) =
  PRE n : INT
  THEN
    IF n > 0 THEN
      log := log <- "pos"
    ELSIF n = 0 THEN
      log := log <- "zero"
    ELSE
      log := log <- "neg"
    END
  END
END
