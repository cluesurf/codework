#COMPILE EXE
#DIM ALL

SUB RecordSign(BYVAL n AS LONG, BYREF logText AS STRING)
  IF n > 0 THEN
    logText = logText & "pos;"
  ELSEIF n = 0 THEN
    logText = logText & "zero;"
  ELSE
    logText = logText & "neg;"
  END IF
END SUB

FUNCTION PBMAIN() AS LONG
  LOCAL logText AS STRING
  RecordSign 4, logText
  RecordSign 0, logText
  RecordSign -2, logText
  STDOUT logText
END FUNCTION
