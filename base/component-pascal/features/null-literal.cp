MODULE NullLiteral;

  TYPE
    NamePtr* = POINTER TO RECORD text*: ARRAY 32 OF CHAR END;

  PROCEDURE DisplayName* (nickname: NamePtr; OUT result: ARRAY OF CHAR);
  BEGIN
    IF nickname = NIL THEN
      result := "guest"
    ELSE
      result := nickname.text$
    END
  END DisplayName;

  PROCEDURE CheckAbsent* (OUT out: ARRAY OF CHAR);
    VAR nickname: NamePtr;
  BEGIN
    nickname := NIL;
    DisplayName(nickname, out)
  END CheckAbsent;

END NullLiteral.
