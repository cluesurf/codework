LOCAL log, first, second
log = CREATEOBJECT("Collection")
first = CREATEOBJECT("TrackedBuffer", "alpha", log)
second = first
first = .NULL.   && still referenced by second
? log.Count      && 0
second = .NULL.  && last ref dropped; Destroy fires now
? log.Item(1)    && "alpha"

DEFINE CLASS TrackedBuffer AS Custom
  label = ""
  log = .NULL.
  PROCEDURE Init(cLabel, oLog)
    THIS.label = cLabel
    THIS.log = oLog
  ENDPROC
  PROCEDURE Destroy
    THIS.log.Add(THIS.label)
  ENDPROC
ENDDEFINE
