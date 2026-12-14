LOCAL nickname
nickname = .NULL.
? display_name(nickname)  && "guest"
? display_name("Ada")     && "Ada"
? display_name("")        && ""

FUNCTION display_name(nickname)
  IF ISNULL(nickname)
    RETURN "guest"
  ENDIF
  RETURN nickname
ENDFUNC
