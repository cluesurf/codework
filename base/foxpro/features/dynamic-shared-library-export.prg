* Build as an in-process shared DLL: BUILD MTDLL mathlib FROM mathlib
DEFINE CLASS MathLib AS Session OLEPUBLIC
  FUNCTION multiplyValues(a AS Integer, b AS Integer) AS Integer
    RETURN a * b
  ENDFUNC
ENDDEFINE

* External host invocation:
* oLib = CREATEOBJECT("mathlib.MathLib")
* ? oLib.multiplyValues(6, 7)  && 42
