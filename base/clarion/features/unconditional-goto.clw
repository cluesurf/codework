  PROGRAM
  MAP
ProcessWork PROCEDURE(BYTE ok1, BYTE ok2),STRING
  END

  CODE
  MESSAGE(ProcessWork(TRUE, FALSE))

ProcessWork PROCEDURE(BYTE ok1, BYTE ok2)
status STRING(30)
  CODE
  status = 'step1'
  IF NOT ok1 THEN GOTO CleanupLabel END
  status = 'step2'
  IF NOT ok2 THEN GOTO CleanupLabel END
  status = 'done'
CleanupLabel
  RETURN CLIP(status) & ':cleaned'
