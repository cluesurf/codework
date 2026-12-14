FUNCTION pick_label, flag
  COMPILE_OPT idl2
  ; Variables in IDL have routine-wide scope rather than block scope.
  IF flag THEN BEGIN
    label = 'ready'
  ENDIF
  RETURN, ISA(label) ? label : !NULL
END

PRINT, pick_label(1B)
PRINT, ISA(pick_label(0B), /NULL)
END
