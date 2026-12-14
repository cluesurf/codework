DIM failOnce AS INTEGER
DIM attempts AS INTEGER
failOnce = -1
attempts = 0
ON ERROR GOTO RetryHandler
FetchLine:
  IF failOnce <> 0 AND attempts = 0 THEN ERROR 57
  PRINT "succeeded on attempt"; attempts
  END

RetryHandler:
  attempts = attempts + 1
  RESUME FetchLine
