FUNCTION process, ok1, ok2
  COMPILE_OPT idl2
  status = 'ok'
  IF ~ok1 THEN BEGIN
    status = 'err1'
    GOTO, cleanup
  ENDIF
  IF ~ok2 THEN BEGIN
    status = 'err2'
    GOTO, cleanup
  ENDIF

cleanup:
  RETURN, status + '+cleaned'
END

PRINT, process(1B, 1B)
PRINT, process(0B, 1B)
END
