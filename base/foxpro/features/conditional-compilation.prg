#DEFINE TARGET_WINDOWS .T.

? platform_sep()

FUNCTION platform_sep()
  #IF TARGET_WINDOWS
    RETURN "\"
  #ELSE
    RETURN "/"
  #ENDIF
ENDFUNC
