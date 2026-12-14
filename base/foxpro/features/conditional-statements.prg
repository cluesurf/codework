LOCAL log
log = CREATEOBJECT("Collection")
record_sign(5, log)
record_sign(0, log)
record_sign(-3, log)

PROCEDURE record_sign(n, log)
  IF n > 0
    log.Add("pos")
  ELSE
    IF n = 0
      log.Add("zero")
    ELSE
      log.Add("neg")
    ENDIF
  ENDIF
ENDPROC
