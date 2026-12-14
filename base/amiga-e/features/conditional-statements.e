PROC recordSign(n, log)
  IF n > 0
    StrAdd(log, 'pos')
  ELSEIF n = 0
    StrAdd(log, 'zero')
  ELSE
    StrAdd(log, 'neg')
  ENDIF
ENDPROC
