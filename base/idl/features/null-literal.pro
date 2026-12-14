FUNCTION display_name, nickname
  COMPILE_OPT idl2
  IF ISA(nickname, /NULL) THEN RETURN, 'guest'
  RETURN, nickname
END

nickname = !NULL
PRINT, display_name(nickname)
PRINT, display_name('Ada')
END
