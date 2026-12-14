FUNCTION divides, a, b
  COMPILE_OPT idl2
  RETURN, (b MOD a) EQ 0L
END

PRO Divisor__define
  COMPILE_OPT idl2
  void = { Divisor, INHERITS IDL_Object, value: 1L }
END

FUNCTION Divisor::Init, value
  COMPILE_OPT idl2
  self.value = value
  RETURN, 1
END

FUNCTION Divisor::_overloadMod, left, right
  COMPILE_OPT idl2
  RETURN, divides(left.value, right)
END

; Built-in MOD is infix; overloading _overloadMod dispatches divides infix.
PRINT, OBJ_NEW('Divisor', 3L) MOD 12L
PRINT, OBJ_NEW('Divisor', 5L) MOD 12L
END
