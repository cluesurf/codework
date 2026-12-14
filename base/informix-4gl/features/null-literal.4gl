MAIN
  DEFINE nickname CHAR(20)

  INITIALIZE nickname TO NULL
  DISPLAY display_name(nickname)
  LET nickname = "Ada"
  DISPLAY display_name(nickname)
END MAIN

FUNCTION display_name(nickname)
  DEFINE nickname CHAR(20)
  IF nickname IS NULL THEN
    RETURN "guest"
  END IF
  RETURN nickname CLIPPED
END FUNCTION
