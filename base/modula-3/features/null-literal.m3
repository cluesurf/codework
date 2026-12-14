MODULE NullLiteral;

PROCEDURE DisplayName (nickname: TEXT): TEXT =
BEGIN
  IF nickname = NIL THEN
    RETURN "guest";
  END;
  RETURN nickname;
END DisplayName;

VAR
  nickname: TEXT := NIL;
BEGIN
  EVAL DisplayName (nickname);
  EVAL DisplayName ("Ada");
END NullLiteral.
