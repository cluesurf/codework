PRO record_sign, n, log
  COMPILE_OPT idl2
  IF n GT 0 THEN BEGIN
    log.Add, 'pos'
  ENDIF ELSE IF n EQ 0 THEN BEGIN
    log.Add, 'zero'
  ENDIF ELSE BEGIN
    log.Add, 'neg'
  ENDELSE
END

entries = LIST()
record_sign, 4, entries
record_sign, 0, entries
record_sign, -9, entries
PRINT, entries.ToArray()
END
