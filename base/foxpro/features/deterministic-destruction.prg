LOCAL log
log = CREATEOBJECT("Collection")
runOuter(log)
? log.Item(1), log.Item(2)  && "drop:inner", "drop:outer"

PROCEDURE runOuter(log)
  LOCAL outerGuard
  outerGuard = CREATEOBJECT("ScopeGuard", "outer", log)
  runInner(log)
ENDPROC

PROCEDURE runInner(log)
  LOCAL innerGuard
  innerGuard = CREATEOBJECT("ScopeGuard", "inner", log)
ENDPROC

DEFINE CLASS ScopeGuard AS Custom
  name = ""
  log = .NULL.
  PROCEDURE Init(cName, oLog)
    THIS.name = cName
    THIS.log = oLog
  ENDPROC
  PROCEDURE Destroy
    THIS.log.Add("drop:" + THIS.name)
  ENDPROC
ENDDEFINE
