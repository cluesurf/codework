? pickLabel(.T.)  && "enabled"
? pickLabel(.F.)  && "disabled"

FUNCTION pickLabel(flag)
  IF flag
    LOCAL label
    label = "enabled"
  ELSE
    label = "disabled"
  ENDIF
  RETURN label
ENDFUNC
