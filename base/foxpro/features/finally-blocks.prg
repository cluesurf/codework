LOCAL log
log = CREATEOBJECT("Collection")
TRY
  runWithCleanup(.T., log)
CATCH
ENDTRY
? log.Item(1), log.Item(2)  && "open", "closed"

PROCEDURE runWithCleanup(shouldFail, log)
  TRY
    log.Add("open")
    IF shouldFail
      THROW "failure"
    ENDIF
  FINALLY
    log.Add("closed")
  ENDTRY
ENDPROC
