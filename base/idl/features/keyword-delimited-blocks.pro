FUNCTION classify_sign, n
  COMPILE_OPT idl2
  IF n GT 0 THEN BEGIN
    RETURN, 'positive'
  ENDIF ELSE IF n LT 0 THEN BEGIN
    RETURN, 'negative'
  ENDIF ELSE BEGIN
    RETURN, 'zero'
  ENDELSE
END

PRINT, classify_sign(5)
PRINT, classify_sign(-2)
PRINT, classify_sign(0)
END
