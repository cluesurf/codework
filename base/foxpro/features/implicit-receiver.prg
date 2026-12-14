LOCAL counter
counter = CREATEOBJECT("Counter", 10)
WITH counter
  .add(5)
  .add(3)
  ? .value  && 18
ENDWITH

DEFINE CLASS Counter AS Custom
  value = 0
  PROCEDURE Init(startValue)
    THIS.value = startValue
  ENDPROC
  PROCEDURE add(delta)
    THIS.value = THIS.value + delta
  ENDPROC
ENDDEFINE
