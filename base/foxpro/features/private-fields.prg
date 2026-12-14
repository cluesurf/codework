LOCAL counter
counter = CREATEOBJECT("SecretCounter")
? counter.next()  && 1
? counter.next()  && 2
* counter.count   && Error: Property COUNT is not found (HIDDEN)

DEFINE CLASS SecretCounter AS Custom
  HIDDEN count
  count = 0
  FUNCTION next()
    THIS.count = THIS.count + 1
    RETURN THIS.count
  ENDFUNC
ENDDEFINE
