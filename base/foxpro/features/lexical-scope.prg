LOCAL adder
adder = CREATEOBJECT("Adder", 10)
? runCaller(adder)  && 15

FUNCTION runCaller(adder)
  LOCAL base
  base = 100
  RETURN adder.addBase(5)
ENDFUNC

DEFINE CLASS Adder AS Custom
  base = 0
  PROCEDURE Init(baseValue)
    THIS.base = baseValue
  ENDPROC
  FUNCTION addBase(x)
    RETURN x + THIS.base
  ENDFUNC
ENDDEFINE
