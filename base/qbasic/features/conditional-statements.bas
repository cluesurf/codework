DECLARE SUB RecordSign (n AS INTEGER, logOut AS STRING)
DIM entry AS STRING
CALL RecordSign(-5, entry)
PRINT entry
END

SUB RecordSign (n AS INTEGER, logOut AS STRING)
  IF n > 0 THEN
    logOut = logOut + "pos"
  ELSEIF n = 0 THEN
    logOut = logOut + "zero"
  ELSE
    logOut = logOut + "neg"
  END IF
END SUB
