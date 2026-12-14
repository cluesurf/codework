PROC pickLabel(flag)
  IF flag
    DEF label = 'active'
  ELSE
    label := 'idle'
  ENDIF
ENDPROC label
