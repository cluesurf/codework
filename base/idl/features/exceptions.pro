FUNCTION parse_positive, text
  COMPILE_OPT idl2
  value = LONG(text)
  IF value LE 0L THEN MESSAGE, 'Input must be positive'
  RETURN, value
END

FUNCTION safe_positive, text
  COMPILE_OPT idl2
  CATCH, error_status
  IF error_status NE 0 THEN BEGIN
    CATCH, /CANCEL
    RETURN, 0L
  ENDIF
  RETURN, parse_positive(text)
END

PRINT, safe_positive('12')
PRINT, safe_positive('-4')
END
