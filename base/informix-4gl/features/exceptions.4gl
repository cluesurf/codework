MAIN
  DISPLAY parsePositive("-4")
  DISPLAY parsePositive("12")
END MAIN

FUNCTION parsePositive(text)
  DEFINE text CHAR(16)
  DEFINE num INTEGER
  WHENEVER ERROR GOTO bad_input
  LET num = text
  IF num <= 0 THEN
    GOTO bad_input
  END IF
  WHENEVER ERROR STOP
  RETURN num
  LABEL bad_input:
  WHENEVER ERROR STOP
  RETURN 0
END FUNCTION
