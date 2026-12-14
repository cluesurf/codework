MODULE ConditionalStatements;

  PROCEDURE RecordSign* (n: INTEGER; OUT log: ARRAY OF CHAR);
  BEGIN
    IF n > 0 THEN
      log := "pos"
    ELSIF n = 0 THEN
      log := "zero"
    ELSE
      log := "neg"
    END
  END RecordSign;

END ConditionalStatements.
