  PROGRAM
  MAP
RecordSign PROCEDURE(LONG n, *STRING logBuf)
  END
logText STRING(40)

  CODE
  RecordSign(5, logText)
  RecordSign(0, logText)
  RecordSign(-2, logText)
  MESSAGE(CLIP(logText))

RecordSign PROCEDURE(LONG n, *STRING logBuf)
  CODE
  IF n > 0
    logBuf = CLIP(logBuf) & 'pos '
  ELSIF n = 0
    logBuf = CLIP(logBuf) & 'zero '
  ELSE
    logBuf = CLIP(logBuf) & 'neg '
  END
